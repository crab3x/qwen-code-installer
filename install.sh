#!/bin/bash
set -e

APP_NAME="qwen"
INSTALL_DIR="/opt/qwen-app"
BIN_PATH="/usr/local/bin/$APP_NAME"
SRC_DIR=$(cd "$(dirname "$0")"; pwd)

echo ">>> 开始离线安装 $APP_NAME ..."

if [ "$EUID" -ne 0 ]; then
  echo "错误: 请使用 sudo 运行此脚本"
  exit 1
fi

echo "正在创建安装目录: $INSTALL_DIR"
mkdir -p "$INSTALL_DIR/qwen-code"

echo "正在部署软件包和启动脚本..."
cp -a "$SRC_DIR/qwen-code/." "$INSTALL_DIR/qwen-code/"
cp -a "$SRC_DIR/qwen" "$INSTALL_DIR/qwen"

chmod +x "$INSTALL_DIR/qwen"

echo "正在创建全局软链接: $BIN_PATH"
ln -sf "$INSTALL_DIR/qwen" "$BIN_PATH"

echo "------------------------------------------------"
echo "安装完成！"
echo "验证方式: 直接在终端输入 '$APP_NAME --version'"
