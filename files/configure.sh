#!/bin/bash
set -x
DEV=cmcc_rax3000m-nand-ubootmod
SYM=CONFIG_TARGET_mediatek_filogic_DEVICE_${DEV}

printf 'CONFIG_TARGET_mediatek=y\nCONFIG_TARGET_mediatek_filogic=y\n' > .config
make defconfig
echo "EXIT_defconfig1=$?"
echo "--- 设备符号总数 ---"
grep -c 'DEVICE_' .config || true
echo "--- 目标设备行 ---"
grep -n "${DEV}" .config || echo NONE

sed -i "s|^# ${SYM} is not set|${SYM}=y|" .config
make defconfig
echo "EXIT_defconfig2=$?"

echo "--- 选中结果 ---"
grep -n "${DEV}\|^CONFIG_TARGET_PROFILE" .config
if ! grep -q "^${SYM}=y" .config; then
  echo "ERROR: 设备未选中"
  exit 1
fi
