#!/bin/bash
# 檢查與安裝 miniKube
if ! command brew list minikube &> /dev/null; then
    echo "miniKube 未安裝，正在安裝..."
    # 使用 Homebrew 安裝 miniKube
    brew install minikube
else
    echo "miniKube 已安裝"
fi

# 檢查與安裝 Qemu 驅動
if ! command brew list qemu &> /dev/null; then
    echo "Qemu 驅動未安裝，正在安裝..."
    # 使用 Homebrew 安裝 Qemu
    brew install qemu
else
    echo "Qemu 驅動已安裝"
fi

# 安裝 Qemu 網路驅動 socket_vmnet
if ! command brew list socket_vmnet &> /dev/null; then
    echo "socket_vmnet 未安裝，正在安裝..."
    # 使用 Homebrew 安裝 socket_vmnet
    brew install socket_vmnet
    HOMEBREW=$(which brew) && sudo ${HOMEBREW} services start socket_vmnet
else
    echo "socket_vmnet 已安裝"
fi