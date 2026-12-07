#!/bin/bash
set -x
printf 'CONFIG_TARGET_mediatek=y\nCONFIG_TARGET_mediatek_filogic=y\n' > .config
make defconfig
echo "EXIT_defconfig1=$?"
echo "--- DEVICE_ 符号总数 ---"
grep -c 'DEVICE_' .config || true
echo "--- rax3000m 相关符号 ---"
grep 'rax3000m' .config || echo "NONE"
SYM=$(grep -oE 'CONFIG_TARGET_mediatek_filogic_DEVICE_[A-Za-z0-9_-]+' .config | grep ubootmod | head -1)
echo "SYM=[$SYM]"
if [ -n "$SYM" ]; then
  sed -i "s|^# ${SYM} is not set|${SYM}=y|" .config
  make defconfig
  echo "EXIT_defconfig2=$?"
  echo "--- 选中的设备 ---"
  grep -n 'ubootmod' .config || echo "NONE"
else
  echo "ERROR: 未找到 ubootmod 设备符号"
  exit 1
fi
