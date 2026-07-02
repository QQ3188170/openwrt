#!/bin/bash
#
# Copyright (c) 2019-2020 P3TERX <https://p3terx.com>
#
# This is free software, licensed under the MIT License.
# See /LICENSE for more information.
#
# https://github.com/P3TERX/Actions-OpenWrt
# File name: diy-part2.sh
# Description: OpenWrt DIY script part 2 (After Update feeds)
#
function git_sparse_clone() {
  branch="$1" repourl="$2" && shift 2
  git clone --depth=1 -b $branch --single-branch --filter=blob:none --sparse $repourl
  repodir=$(echo $repourl | awk -F '/' '{print $(NF)}')
  cd $repodir && git sparse-checkout set $@
  mv -f $@ ../package
  cd .. && rm -rf $repodir
}

git clone https://github.com/zzsj0928/luci-app-pushbot package/luci-app-pushbot

rm -rf package/feeds/luci/luci-app-openclash/
git_sparse_clone master https://github.com/vernesong/OpenClash luci-app-openclash

#sed -i 's/192.168.1.1/192.168.2.1/g' package/base-files/files/bin/config_generate
