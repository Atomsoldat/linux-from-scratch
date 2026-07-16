#!/bin/bash

sudo groupadd lfs

# -s use /bin/bash as shell
# -g define primary group
# -m create home
# -k populate homedir with content of /dev/null (basically don't use a skeleton dir)
# this is because we don't want to influence the build environment
sudo useradd -s /bin/bash -g lfs -m -k /dev/null lfs
