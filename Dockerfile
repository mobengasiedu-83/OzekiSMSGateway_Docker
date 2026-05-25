FROM ubuntu:22.04

ENV TZ=Africa/Accra
ENV DEBIAN_FRONTEND=noninteractive

# Set timezone
RUN ln -snf /usr/share/zoneinfo/$TZ /etc/localtime \
 && echo $TZ > /etc/timezone

# Install dependencies and Ozeki (Mono version)
RUN apt-get update \
 && apt-get install -y \
    wget \
    mono-complete \
    libturbojpeg \
    libportaudio2 \
    xvfb \
    libspeexdsp1 \
    libspeex1 \
    fonts-symbola \
    libv4l-0 \
    unzip \
    libnss3-tools \
    tzdata \
 && wget https://ozeki-sms-gateway.com/attachments/702/installlinux_1703175267_ozekismsgateway_10.4.16_all.deb \
 && mkdir -p /var/lib/ozeki/Data \
 && echo "passwd123@TXTGH" > /var/lib/ozeki/Data/setuppassword.txt \
 && dpkg -i installlinux_1703175267_ozekismsgateway_10.4.16_all.deb \
 && rm -f installlinux_1703175267_ozekismsgateway_10.4.16_all.deb \
 && rm -rf /var/lib/apt/lists/*

# Default startup command
CMD ["mono", "/usr/lib/ozeki/BaseSystem/v1.0.0/Ozeki_Starter.exe", "/run"]
