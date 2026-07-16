#!/bin/bash

scripts_dir=$(dirname $(realpath $0))
. ${scripts_dir}/000_set_env_vars.sh

set -euo pipefail


sudo mkdir -p $LFS

# we want the target to have clean permissions
sudo chown root:root $LFS

sudo mkdir -pv $LFS/{etc,var} $LFS/usr/{bin,lib,sbin}

for i in bin lib sbin; do
  sudo ln -sv usr/$i $LFS/$i
done

case $(uname -m) in
  x86_64) sudo mkdir -pv $LFS/lib64 ;;
esac
