set -euo pipefail

# ~lfs is equivalent to "the homedir of lfs"
# quoting heredoc delimiters means variables will not be
# substituted

sudo -u lfs tee ~lfs/.bash_profile > /dev/null << "EOF"
exec env -i HOME=$HOME TERM=$TERM PS1='\u:\w\$ ' /bin/bash
EOF

sudo -u lfs tee ~lfs/.bashrc > /dev/null << "EOF"
# turn off hashing (resolve commands via PATH each time, do not remember previous paths)
set +h
umask 022
LFS=/mnt/lfs
LC_ALL=POSIX
LFS_TGT=$(uname -m)-lfs-linux-gnu
PATH=/usr/bin
if [ ! -L /bin ]; then PATH=/bin:$PATH; fi
PATH=$LFS/tools/bin:$PATH
CONFIG_SITE=$LFS/usr/share/config.site
export LFS LC_ALL LFS_TGT PATH CONFIG_SITE

# use as many cores for compilation as possible
export MAKEFLAGS=-j$(nproc)
EOF
