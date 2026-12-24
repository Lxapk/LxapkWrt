#!/bin/bash
#
# https://github.com/P3TERX/Actions-OpenWrt
# File name: diy-part1.sh
# Description: OpenWrt DIY script part 1 (Before Update feeds)
#
# Copyright (c) 2019-2024 P3TERX <https://p3terx.com>
#
# This is free software, licensed under the MIT License.
# See /LICENSE for more information.
#

# Uncomment a feed source
#sed -i 's/^#\(.*helloworld\)/\1/' feeds.conf.default

# Add a feed source
#echo 'src-git helloworld https://github.com/fw876/helloworld' >>feeds.conf.default
#echo 'src-git passwall https://github.com/xiaorouji/openwrt-passwall' >>feeds.conf.default

# 使用 O2 级别的优化
sed -i 's,Os,O2 -march=x86-64-v2,g' include/target.mk

# 关闭 Spectre & Meltdown 补丁
sed -i 's,noinitrd,noinitrd mitigations=off,g' target/linux/x86/image/grub-efi.cfg
sed -i 's,noinitrd,noinitrd mitigations=off,g' target/linux/x86/image/grub-iso.cfg
sed -i 's,noinitrd,noinitrd mitigations=off,g' target/linux/x86/image/grub-pc.cfg

# 删除与当前内核不兼容的 952 conntrack 补丁（上游新增后未 refresh，24.10/25.12 均失效）
# 注意：改名（如 .patch.disabled）无效，quilt 仍会把它当补丁应用，必须删除或移出该目录
for p in target/linux/generic/hack-*/952-*conntrack-events-support-multiple-registrant.patch; do
  [ -f "$p" ] && rm -f "$p" && echo "Removed: $p"
done
