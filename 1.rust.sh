#!/bin/bash

# 创建人:   yaobo
# 创建时间: 2021.02.28


echo "======================安装 工具链依赖项=============================="
apt-get update \
    && apt-get install -y git net-tools wget telnet curl gcc clang ninja-build zip unzip libudev-dev tar xz-utils \
    libusb-1.0-0 libssl-dev pkg-config python3 python3-pip python3-venv libpython3-all-dev python3-virtualenv\
    && apt-get clean -y && rm -rf /var/lib/apt/lists/* /tmp/library-scripts

# apt-get install git net-tools wget telnet curl gcc clang ninja-build zip unzip libudev-dev tar xz-utils 
# apt-get install libusb-1.0-0 libssl-dev pkg-config python3 python3-pip python3-venv libpython3-all-dev python3-virtualenv
# apt-get clean -y  
# apt install libuv1 libuv1-dev
# rm -rf /var/lib/apt/lists/* /tmp/library-scripts


 
echo "======================安装rustup=============================="
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s --   --default-toolchain none -y --profile minimal
 

#添加环境变量
echo 'export PATH=${PATH}:/root/.cargo/bin' >> /etc/profile
source /etc/profile

rustup default nightly
#rustup default esp
rustup component add rustfmt

cargo install cargo-generate
#缓存
cargo install sccache


# espup 同时安装和维护 Xtensa and RISC-V architectures 两种 CPU 架构工具链，包括 esp fork 的 rust， GCC 和 LLVM 等
# Rust 官方编译器提供了对 RISC-V target 的 Tier2 支持，可以直接向官方 toolchain 添加对应 target：
rustup toolchain install nightly --component rust-src
# For no_std (bare-metal) applications
rustup target add riscv32imc-unknown-none-elf # For ESP32-C2 and ESP32-C3
rustup target add riscv32imac-unknown-none-elf # For ESP32-C6 and ESP32-H2