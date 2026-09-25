#!/bin/bash
# colcon build needs ROS on PATH
set -eo pipefail
source /opt/ros/jazzy/setup.bash
set -u

WS="${WS:-/workspace/uav-lawn}"
PX4="${PX4:-/workspace/PX4-Autopilot}"

PX4_REPO=https://github.com/PX4/PX4-Autopilot.git
PX4_MSGS_REPO=https://github.com/PX4/px4_msgs.git
DDS_REPO=https://github.com/eProsima/Micro-XRCE-DDS-Agent.git
DDS_VER=v2.4.3

make_px4() {
    if [ ! -d "$PX4/.git" ]; then
        git clone --recursive "$PX4_REPO" "$PX4"
        bash "$PX4/Tools/setup/ubuntu.sh" --no-sim-tools --no-nuttx  # gazebo/ros already exists
    fi
    make -C "$PX4" px4_sitl
}

make_ros_package() {
    mkdir -p "$WS/src"
    [ -d "$WS/src/px4_msgs/.git" ] || git clone "$PX4_MSGS_REPO" "$WS/src/px4_msgs"
    [ -d "$WS/src/Micro-XRCE-DDS-Agent/.git" ] || \
        git clone -b "$DDS_VER" "$DDS_REPO" "$WS/src/Micro-XRCE-DDS-Agent"
}


make_px4
make_ros_package

cd "$WS"
colcon build
echo "built. in new shell: source $WS/install/setup.bash"
echo "QGC does NOT come installed, see https://docs.qgroundcontrol.com/Stable_V5.0/en/qgc-user-guide/releases/daily_builds.html"
echo "to setup bridge: MicroXRCEAgent udp4 -p 8888"
echo "to setup px4: cd "$PX4" && make px4_sitl gz_x500"

# source /workspace/uav-lawn/install/setup.bash in each terminal and after first successful build of new pkg