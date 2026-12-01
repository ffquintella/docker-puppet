# docker-puppet

## License
This code is subject to the GNU GPL License as described in the LICENSE file

## Introduction

Simple docker files with OpenVox (Puppet fork) embedded to be user as a provision tool in the image creation process.

## Versions.

* 10.9.5 - Update - OpenVox 9.5 (Puppet fork by Vox Pupuli) using rocky linux 10
* 9.8.24 - Update - OpenVox 8.24 (Puppet fork by Vox Pupuli) using rocky linux 9
* 9.8.5 - Update - Puppet 8.5 changed base image to rocky linux 9.3
* 9.8.1 - Update - Puppet 8 changed base image to rocky linux 9
* 8.8.2 - Update - Small upgrades
* 8.8.1 - Update - Puppet 7 changed base image to rocky linux 8
* 1.5.1 - Update - Puppet 6.1 changed base image to centos 7 official
* 1.4.1 - Update - Puppet 5.5
* 1.3.1 - Update
* 1.2.1 - Update
* 1.1.3 - Update
* 1.1.2 - Update
* 1.1.1 - Centos 7 - minimal - Puppet 1.7.0-1
* 1.0.2 - Centos 7 - minimal - Puppet 1.6.0-1

## Tags

Docker image tags (`ffquintella/docker-puppet`):

- latest - most recent production image (currently 10.9.5)
- 10.9.5 - Rocky Linux 10 + OpenVox 9.5 (`<rocky major>.<openvox major>.<openvox minor>`)
- dev / 10.9.5-dev - development image

Image variants:

- systemd - systemd enabled version

## Building

```
make build      # build the production image
make test       # runs `puppet --version` in the image
make push       # push to docker.io/ffquintella/docker-puppet
```

The `puppet` command is kept in the PATH for compatibility; it is provided by the OpenVox agent.

Please report any bugs
