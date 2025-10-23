#!/bin/bash
# 使用者選擇啟動或停止 miniKube
echo "請選擇操作："
echo "1) 啟動 miniKube"
echo "2) 停止 miniKube"
read -p "輸入選項 (1 或 2): " choice

if [ "$choice" == "1" ]; then
    echo "正在啟動 miniKube..."
    minikube start --driver=qemu --network socket_vmnet
    echo "miniKube 已啟動"
elif [ "$choice" == "2" ]; then
    echo "正在停止 miniKube..."
    minikube stop
    echo "miniKube 已停止"
else
    echo "無效的選項，請輸入 1 或 2"
fi