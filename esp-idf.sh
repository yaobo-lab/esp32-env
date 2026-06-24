#!/bin/bash

# 创建人:   yaobo
# 创建时间: 2021.02.28

# https://github.com/esp-rs/esp-idf-template#prerequisites
# linux 安装工具链
# https://docs.espressif.com/projects/esp-idf/zh_CN/latest/esp32/get-started/linux-setup.html

sudo apt update
apt-get install libudev-dev
sudo apt-get install git wget flex bison gperf python3 python3-pip python3-venv cmake ninja-build ccache libffi-dev libssl-dev dfu-util libusb-1.0-0

# 安装 eim
echo "deb [trusted=yes] https://dl.espressif.com/dl/eim/apt/ stable main" | sudo tee /etc/apt/sources.list.d/espressif.list
sudo apt update
sudo apt install eim


# 在线安装
eim install


# 进入安装目录
cd /root/.espressif/esp-idf/v5.2.3
git submodule update --init --recursive