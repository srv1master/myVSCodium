FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive
ENV TZ=Europe/Berlin

# 1. Basis-System & Repositories
RUN apt-get update && apt-get install -y \
    curl ca-certificates gnupg lsb-release sudo software-properties-common wget \
    tzdata locales language-pack-de language-pack-de-base \
    && ln -snf /usr/share/zoneinfo/$TZ /etc/localtime && echo $TZ > /etc/timezone \
    && locale-gen de_DE.UTF-8

# VSCodium Repo hinzufügen
RUN wget -qO - https://gitlab.com/paulcarroty/vscodium-deb-rpm-repo/raw/master/pub.gpg | gpg --dearmor | dd of=/usr/share/keyrings/vscodium-archive-keyring.gpg && \
    echo 'deb [ signed-by=/usr/share/keyrings/vscodium-archive-keyring.gpg ] https://download.vscodium.com/debs vscodium main' | tee /etc/apt/sources.list.d/vscodium.list

# 2. Installation von VSCodium und Desktop-Umgebung
RUN apt-get update && apt-get install -y \
    codium \
    openssh-server \
    xvfb \
    x11vnc \
    novnc \
    websockify \
    openbox \
    devilspie2 \
    dbus-x11 \
    wmctrl \
    git \
    build-essential \
    python3-pip \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

# 3. Konfiguration
ENV LANG=de_DE.UTF-8
ENV LANGUAGE=de_DE:de
ENV LC_ALL=de_DE.UTF-8
ENV DISPLAY=:1

RUN echo 'root:codepass' | chpasswd && \
    sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config && \
    ssh-keygen -A && \
    mkdir -p /run/sshd

WORKDIR /root
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

# Verzeichnisse für Persistenz
RUN mkdir -p /root/.vscode-oss /root/workspace /root/.config/VSCodium

EXPOSE 22 8082
ENTRYPOINT ["/entrypoint.sh"]
