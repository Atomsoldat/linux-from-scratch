These scripts were created for installing LFS v13.0

- The script up to `099` are meant to be run as whatever our "regular user" is. `sudo` is required
- The scripts from `100` upwards are meant to be run as the `lfs` user

### Cross Compilation
**build** - the machine we run a build on; confusingly also sometimes referred to as `host`
**host** - the machine where the built programs will run
**target** - the machine, that a compiler produces code for. It may be different from both the build and the host

It is possible to pass the intended `host` of a build proccess via  the autoconf cli flag `--host`
