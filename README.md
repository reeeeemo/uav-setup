Setup
-----------
Git clone this repository into a WSL2 instance (or if you're on linux, just the terminal). Run `code .` to open, run the devcontainer VSC extension and then rebuild + reopen container.

Uses Gazebo Jetty + ROS2 Jazzy
https://gazebosim.org/docs/jetty/ros2_launch_gazebo/

Install PX4 & MicroXRCE through `bash create_dev_env.sh`

Install QGroundControl from: https://docs.qgroundcontrol.com/Stable_V5.0/en/qgc-user-guide/releases/daily_builds.html

Then do:

```bash
chmod +x QGroundControl-x86_64.AppImage
./QGroundControl-x86_64.AppImage --appimage-extract-and-run
```

Happy Usage!