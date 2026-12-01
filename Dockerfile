ARG BUILDPLATFORM_ARCH=linux/amd64

FROM --platform=${BUILDPLATFORM_ARCH} rockylinux/rockylinux:10 AS development

FROM --platform=${BUILDPLATFORM_ARCH} rockylinux/rockylinux:10 AS production

LABEL MAINTAINER="Felipe Quintella <docker-puppet@felipe.quintella.email>"

LABEL version="r10ov9.5"
LABEL description="This is the base image used to build other images with openvox."


# Installing the openvox repo
RUN dnf -y update; rm -rf /etc/yum.repos.d/puppetlabs.repo; \
dnf -y install https://yum.voxpupuli.org/openvox9-release-el-10.noarch.rpm; \
dnf -y install openvox-agent ; \
ln -s /opt/puppetlabs/bin/puppet /usr/local/bin/puppet ; \
dnf clean all; \
rm -rf /var/cache/*
