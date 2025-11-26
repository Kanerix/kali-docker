FROM kalilinux/kali-rolling:latest
ARG KALI_PASSWORD=kalilinux

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && \
    apt-get -y upgrade && \
    rm -rf /var/lib/apt/lists/*

RUN apt-get update && \
    apt-get -y upgrade && \
    apt-get -yq install \
        kali-linux-headless \
        binutils \
        gdb \
        gdb-multiarch \
        sudo \
        curl \
        wget \
        vim \
        net-tools

RUN apt-get -y autoremove && \
    apt-get clean

RUN useradd -m -s /bin/bash -G sudo kali && \
    echo "kali:${KALI_PASSWORD}" | chpasswd && \
    echo "kali ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

RUN mkdir -p /home/kali/Desktop && \
    chown -R kali:kali /home/kali

USER kali
WORKDIR /home/kali

ENV SHELL=/bin/bash
ENV PASSWORD=kalilinux

EXPOSE 8080

ENTRYPOINT ["/bin/bash"]
CMD ["/bin/bash"]
