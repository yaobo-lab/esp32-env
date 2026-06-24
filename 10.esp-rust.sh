#!/bin/bash

# 创建人:   yaobo
# 创建时间: 2021.02.28
 
 # 设置环境变量
export TMP_DIR_PATH="/mnt/e/esp/toolchain"
export HOST_TRIPLE="x86_64-unknown-linux-gnu"
export TOOLCHAIN_DESTINATION="root/.rustup/toolchains/esp"

# 执行命令
/usr/bin/env bash "${TMP_DIR_PATH}/rust-nightly-${HOST_TRIPLE}/install.sh" --destdir="${TOOLCHAIN_DESTINATION}" --prefix='' --without=rust-docs-json-preview,rust-docs --disable-ldconfig > /dev/null

# 检查命令状态
if [ $? -eq 0 ]; then
    echo "命令执行成功"
else
    echo "命令执行失败"
fi