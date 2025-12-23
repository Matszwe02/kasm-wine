FROM kasmweb/ubuntu-noble-desktop:1.18.0-rolling-daily
USER root

RUN  \
    dpkg --add-architecture i386 &&\
    mkdir -pm755 /etc/apt/keyrings &&\
    wget -O - https://dl.winehq.org/wine-builds/winehq.key | gpg --dearmor -o /etc/apt/keyrings/winehq-archive.key - &&\
    wget -NP /etc/apt/sources.list.d/ https://dl.winehq.org/wine-builds/ubuntu/dists/noble/winehq-noble.sources &&\
    apt update &&\
    apt install -y --install-recommends winehq-stable &&\
    apt-get purge winetricks &&\
    apt-get install -y winetricks &&\
    apt update &&\
    apt install -y libgl1-mesa-dri:i386 libvulkan1:i386 exe-thumbnailer tumbler &&\
    apt upgrade -y &&\
    apt install -y --reinstall wine-stable winetricks

# Userspace Runtime
ENV HOME /home/kasm-user
WORKDIR $HOME
USER 1000

CMD ["--tail-log"]
