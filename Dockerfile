# Dockerfile - builds an Ubuntu 16.04 image that can compile and run xv6.
#   Adds the only build/run dependencies xv6 needs on top of the base image:
#   make, gcc-multilib (32-bit support) and qemu-system. git (already present)
#   is used only at build time to clone xv6 into /xv6 and is purged afterwards.
#   Run xv6 inside the container with: make qemu-nox
# Student: Omer Yitzhaki   ID: 325540201

FROM ubuntu:16.04

# add from local directory
# ADD ./xv6-11 /xv6-11
RUN apt-get -qq update && \
# --no-install-recommends reduces the Image size by almost 15%,
# but in our case git needs --reinstall ca-certificates to work
    apt-get install -y --no-install-recommends --reinstall ca-certificates \
                    git \
# put dependencies here by the same way as git
                    make \
                    gcc-multilib \
                    qemu-system \
    &&git clone https://github.com/mit-pdos/xv6-public.git  xv6 \
    &&chmod +x xv6/*.pl \
#    &&chmod +x xv6-11/*.pl \
####
#    5 lines for general cleanning, -15% in size
    &&apt-get purge -qq git \
    &&apt-get autoremove --purge -qq \
    &&apt-get clean -qq &&rm -rf /var/lib/apt/lists/* \
    &&rm -rf /tmp/* /var/tmp/* \
    &&rm -rf /usr/share/man/* /usr/share/doc/*

WORKDIR /xv6
#WORKDIR /xv6-11

CMD ["/bin/bash"]
