FROM rockylinux:9 AS development

FROM --platform=linux/amd64 rockylinux:9 AS production

LABEL MAINTAINER="Felipe Quintella <docker-puppet@felipe.quintella.email>"

LABEL version="r9ov8.24"
LABEL description="This is the base image used to build other images with openvox."


# Installing the openvox repo
RUN dnf -y update; rm -rf /etc/yum.repos.d/puppetlabs.repo; \
dnf -y install https://yum.voxpupuli.org/openvox8-release-el-9.noarch.rpm; \
dnf -y install openvox-agent ; \
ln -s /opt/puppetlabs/bin/puppet /usr/local/bin/puppet ; \
dnf clean all; \
rm -rf /var/cache/*
