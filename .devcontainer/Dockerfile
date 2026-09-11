FROM osrf/ros:jazzy-desktop-full

ENV DEBIAN_FRONTEND=noninteractive \
    PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_DISABLE_PIP_VERSION_CHECK=1 \
    PIP_NO_CACHE_DIR=1 \
    NVIDIA_VISIBLE_DEVICES=all \
    NVIDIA_DRIVER_CAPABILITIES=all

# Single apt layer: system deps, Gazebo Harmonic bridge, ros2_control, python tooling.
# mesa-utils is here on purpose -- `glxinfo -B` is how you diagnose WSLg GL problems.
RUN apt-get update && apt-get install -y --no-install-recommends \
      build-essential \
      ffmpeg \
      libgl1 \
      libglib2.0-0 \
      libglx-mesa0 \
      mesa-utils \
      sudo \
      python3-pip \
      python3-dev \
      python3-opencv \
      ros-jazzy-ros-gz \
      ros-jazzy-gz-ros2-control \
      ros-jazzy-ros2-control \
      ros-jazzy-ros2-controllers \
    && rm -rf /var/lib/apt/lists/*

# Noble ships an `ubuntu` user at UID 1000; guard in case the base image changes.
RUN if ! id -u ubuntu >/dev/null 2>&1; then useradd -m -u 1000 -s /bin/bash ubuntu; fi \
    && echo 'ubuntu ALL=(ALL) NOPASSWD:ALL' > /etc/sudoers.d/ubuntu \
    && chmod 0440 /etc/sudoers.d/ubuntu

# Jazzy's cv_bridge and image pipeline are built against the numpy 1.x ABI.
# Pin before torch so pip resolves against it instead of pulling numpy 2.x.
RUN pip3 install --no-cache-dir --break-system-packages "numpy<2" \
    && pip3 install --no-cache-dir --break-system-packages \
       --index-url https://download.pytorch.org/whl/cu132 \
       torch torchvision

COPY requirements.txt /tmp/requirements.txt
RUN pip3 install --no-cache-dir --break-system-packages -r /tmp/requirements.txt \
    && rm /tmp/requirements.txt

# /etc/bash.bashrc, not /root/.bashrc: reaches every user and every interactive shell.
RUN echo 'source /opt/ros/jazzy/setup.bash' >> /etc/bash.bashrc \
    && echo '[ -f /workspace/install/setup.bash ] && source /workspace/install/setup.bash' >> /etc/bash.bashrc

WORKDIR /workspace
