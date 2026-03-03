#!/bin/bash

# Root check
if [ "$EUID" -ne 0 ]; then
  echo "[Error] Please run with sudo -> 'sudo ./install.sh'"
  exit 1
fi

echo "[Info] Installing theme..."
cp -r ./linux-arch /usr/share/plymouth/themes

echo "[Info] Setting default theme..."
plymouth-set-default-theme -R linux-arch

echo "[Info] Installation complete."
