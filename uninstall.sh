#!/bin/bash
set -e

APP_NAME="qwen"
INSTALL_DIR="/opt/qwen-app"
BIN_PATH="/usr/local/bin/$APP_NAME"

if [ "$EUID" -ne 0 ]; then
  echo "错误: 请使用 sudo 运行此脚本"
  exit 1
fi

echo ">>> 开始卸载 $APP_NAME ..."

if [ -L "$BIN_PATH" ] || [ -f "$BIN_PATH" ]; then
  echo "正在删除软链接: $BIN_PATH"
  rm -f "$BIN_PATH"
else
  echo "未发现软链接: $BIN_PATH"
fi

if [ -d "$INSTALL_DIR" ]; then
  echo "正在删除安装目录: $INSTALL_DIR"
  rm -rf "$INSTALL_DIR"
else
  echo "未发现安装目录: $INSTALL_DIR"
fi

echo "------------------------------------------------"
echo "卸载完成！"
