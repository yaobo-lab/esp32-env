#!/bin/bash

# 创建人:   yaobo
# 创建时间: 2021.02.28

# 更新工具链 espup update -l=debug

# 手动下载工具链所需 的工具 解压复制至对应的rust cargo bin 目录下
# https://github.com/esp-rs/espup/releases/download/v0.17.1/espup-x86_64-unknown-linux-gnu.zip
# https://github.com/esp-rs/embuild/releases/download/ldproxy-v0.3.2/ldproxy-x86_64-unknown-linux-gnu.zip
# https://github.com/esp-rs/espflash/releases/download/v4.4.0/cargo-espflash-x86_64-unknown-linux-gnu.zip
# https://github.com/esp-rs/espflash/releases/download/v4.4.0/espflash-x86_64-unknown-linux-gnu.zip
# https://github.com/esp-rs/esp-web-flash-server/releases/download/v0.2.1/web-flash-x86_64-unknown-linux-gnu.zip


echo "======================安装 esp32 工具链=============================="

cp ./bin/{cargo-espflash,espflash,espup,ldproxy,ldproxy,web-flash} /root/.cargo/bin

cd  /root/.cargo/bin

chmod a+x espup ldproxy cargo-espflash espflash web-flash