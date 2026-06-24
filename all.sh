#!/bin/bash

# 创建人:   yaobo
# 创建时间: 2021.02.28
# https://docs.espressif.com/projects/esp-idf/zh_CN/stable/esp32/get-started/linux-macos-setup.html
# https://github.com/espressif/esp-idf/tree/master
# https://narukara.github.io/rust-on-esp-book-zh-cn/ esp32 rust book
# https://github.com/esp-rs/rust-build 来源

ESP_BOARD=all
GITHUB_TOKEN
XTENSA_VERSION=latest 
ARCH=amd


# 手动下载工具链所需 的工具
# https://github.com/esp-rs/espup/releases/download/v0.14.0/espup-x86_64-unknown-linux-gnu.zip
# https://github.com/esp-rs/embuild/releases/download/ldproxy-v0.3.2/ldproxy-x86_64-unknown-linux-gnu.zip
# https://github.com/esp-rs/espflash/releases/download/v3.3.0/cargo-espflash-x86_64-unknown-linux-gnu.zip
# https://github.com/esp-rs/espflash/releases/download/v3.3.0/espflash-x86_64-unknown-linux-gnu.zip
# https://github.com/esp-rs/esp-web-flash-server/releases/download/v0.2.1/web-flash-x86_64-unknown-linux-gnu.zip


echo "======================安装 工具链依赖项=============================="
# apt-get update \
#     && apt-get install -y git net-tools wget telnet curl gcc clang ninja-build zip unzip libudev-dev tar xz-utils \
#     libusb-1.0-0 libssl-dev pkg-config python3 python3-pip python3-venv libpython3-all-dev python3-virtualenv\
#     && apt-get clean -y && rm -rf /var/lib/apt/lists/* /tmp/library-scripts


echo "======================安装 rustup=============================="
# curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s --   --default-toolchain none -y --profile minimal


echo "======================安装 esp32 工具链=============================="
ARCH=$(/root/.cargo/bin/rustup show | grep "Default host" | sed -e 's/.* //') && \
curl -L "https://github.com/esp-rs/espup/releases/latest/download/espup-${ARCH}" -o "/root/.cargo/bin/espup" && \
chmod u+x "/root/.cargo/bin/espup" && \
curl -L "https://github.com/esp-rs/embuild/releases/latest/download/ldproxy-${ARCH}.zip" -o "/root/.cargo/bin/ldproxy.zip" && \
unzip "/root/.cargo/bin/ldproxy.zip" -d "/root/.cargo/bin/" && \
rm "/root/.cargo/bin/ldproxy.zip" && \
chmod u+x "/root/.cargo/bin/ldproxy" && \
curl -L "https://github.com/esp-rs/espflash/releases/latest/download/cargo-espflash-${ARCH}.zip" -o "/root/.cargo/bin/cargo-espflash.zip" && \
unzip "/root/.cargo/bin/cargo-espflash.zip" -d "/root/.cargo/bin/" && \
rm "/root/.cargo/bin/cargo-espflash.zip" && \
chmod u+x "/root/.cargo/bin/cargo-espflash" && \
curl -L "https://github.com/esp-rs/espflash/releases/latest/download/espflash-${ARCH}.zip" -o "/root/.cargo/bin/espflash.zip" && \
unzip "/root/.cargo/bin/espflash.zip" -d "/root/.cargo/bin/" && \
rm "/root/.cargo/bin/espflash.zip" && \
chmod u+x "/root/.cargo/bin/espflash" && \
curl -L "https://github.com/esp-rs/esp-web-flash-server/releases/latest/download/web-flash-${ARCH}.zip" -o "/root/.cargo/bin/web-flash.zip" && \
unzip "/root/.cargo/bin/web-flash.zip" -d "/root/.cargo/bin/" && \
rm "/root/.cargo/bin/web-flash.zip" && \
chmod u+x "/root/.cargo/bin/web-flash"
 

#添加环境变量
echo 'export PATH=${PATH}:/root/.cargo/bin' >> /etc/profile
source /etc/profile

# /root/.cargo/bin/espup install  --targets "all" --log-level debug --export-file /root/export-esp.sh
/root/.cargo/bin/espup install  --targets "${ESP_BOARD}" --log-level debug --export-file /root/export-esp.sh


#/root/export-esp.sh
#export PATH="/root/.rustup/toolchains/esp/xtensa-esp-elf/esp-13.2.0_20230928/xtensa-esp-elf/bin:$PATH"
#export LIBCLANG_PATH="/root/.rustup/toolchains/esp/xtensa-esp32-elf-clang/esp-16.0.4-20231113/esp-clang/lib"

echo 'export PATH="/root/.rustup/toolchains/esp/xtensa-esp-elf/esp-13.2.0_20230928/xtensa-esp-elf/bin:$PATH' >> /etc/profile
echo 'export LIBCLANG_PATH="/root/.rustup/toolchains/esp/xtensa-esp32-elf-clang/esp-16.0.4-20231113/esp-clang/lib' >> /etc/profile
source /etc/profile

#chmod +x /root/export-esp.sh
#echo "source /root/export-esp.sh" >> ~/.bashrc
#source ~/.bashrc


# Set default toolchain
rustup default nightly
rustup component add rustfmt

cargo install cargo-generate