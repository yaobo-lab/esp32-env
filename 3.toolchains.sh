#!/bin/bash

# 创建人:   yaobo
# 创建时间: 2021.02.28
# 进入目录 运行安装esp32 工具链

cd /root/.cargo/bin

# 执行这里需要访问github 最好增加翻墙工具，否则会很慢
./espup install  --targets "all" --log-level debug --export-file ./export-esp.sh

# 安装完成后会生成环境变量脚本，如下
# ./export-esp.sh 脚本内容
# echo 'export PATH="/root/.rustup/toolchains/esp/xtensa-esp-elf/esp-13.2.0_20230928/xtensa-esp-elf/bin:$PATH' >> /etc/profile
# echo 'export LIBCLANG_PATH="/root/.rustup/toolchains/esp/xtensa-esp32-elf-clang/esp-16.0.4-20231113/esp-clang/lib' >> /etc/profile
# source /etc/profile

# 安装失败情况，如报 文件存在 即先删除再安装
# rm -rf /data/rust/rustup/toolchains/esp/xtensa-esp32-elf-clang/esp-18.1.2_20240912
# rm -rf /root/.espup/esp-clang

# 添加脚本至到环境变量中
chmod +x  ./export-esp.sh
echo "source /root/.cargo/bin/export-esp.sh" >> ~/.bashrc
source ~/.bashrc
 

 rustup default esp
# 进入目录查看
# cd  cd /root/.rustup/toolchains/esp/xtensa-esp-elf/esp-13.2.0_20230928