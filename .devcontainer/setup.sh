#!/bin/bash
set -e

# 1. ตั้งค่า Locale และติดตั้งแพ็กเกจพื้นฐาน
sudo apt-get update
sudo apt-get install -y locales curl gnupg lsb-release
sudo locale-gen en_US en_US.UTF-8
sudo update-locale LC_ALL=en_US.UTF-8 LANG=en_US.UTF-8

# 2. เพิ่ม Repository ของ ROS2
sudo curl -sSL https://githubusercontent.com -o /usr/share/keyrings/ros-archive-keyring.gpg
echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/ros-archive-keyring.gpg] http://ros.org $(. /etc/os-release && echo $UBUNTU_CODENAME) main" | sudo tee /etc/apt/sources.list.d/ros2.list > /dev/null

# 3. ติดตั้ง ROS2 Humble (ใช้ ros-base + rviz2 + turtlesim เพื่อประหยัดเวลาและพื้นที่)
sudo apt-get update
sudo apt-get install -y \
  ros-humble-ros-base \
  ros-humble-turtlesim \
  ros-humble-rviz2 \
  python3-colcon-common-extensions

# 4. ตั้งค่า Environment อัตโนมัติเมื่อเปิด Terminal
echo "source /opt/ros/humble/setup.bash" >> ~/.bashrc
echo "export DISPLAY=:1" >> ~/.bashrc
