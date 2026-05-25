Below is the **full updated working setup** for **Ozeki SMS Gateway Docker 10.4.16**, timezone **Africa/Accra**, with **HTTP 9509** and **HTTPS 9508** exposed.

## 1. Create project folder

```bash
mkdir -p ~/ozeki_sms_gateway
cd ~/ozeki_sms_gateway
```

## 2. Create Dockerfile

```bash
nano Dockerfile
```

Paste this:

```dockerfile
FROM ubuntu:22.04

ENV TZ=Africa/Accra
ENV DEBIAN_FRONTEND=noninteractive

RUN ln -snf /usr/share/zoneinfo/$TZ /etc/localtime \
 && echo $TZ > /etc/timezone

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

EXPOSE 9515 9516 9508 9509 9775

CMD ["mono", "/usr/lib/ozeki/BaseSystem/v1.0.0/Ozeki_Starter.exe", "/run"]
```

Save and exit.

## 3. Build image

```bash
docker build --no-cache -t sms-gateway .
```

## 4. Remove old container

```bash
docker rm -f sms-gateway 2>/dev/null || true
```

## 5. Run container with all needed ports

```bash
docker run -d \
  --name sms-gateway \
  --restart unless-stopped \
  -p 9615:9515 \
  -p 9616:9516 \
  -p 9508:9508 \
  -p 9509:9509 \
  -p 9775:9775 \
  -v ozeki_data:/var/lib/ozeki \
  sms-gateway
```

## 6. Check logs

```bash
docker logs -f sms-gateway
```

## 7. Check exposed ports

```bash
docker ps
```

You should see mappings like:

```text
0.0.0.0:9615->9515/tcp
0.0.0.0:9616->9516/tcp
0.0.0.0:9508->9508/tcp
0.0.0.0:9509->9509/tcp
0.0.0.0:9775->9775/tcp
```

## 8. Access Ozeki

Web UI:

```text
http://YOUR_SERVER_IP:9615
```

HTTP API:

```text
http://YOUR_SERVER_IP:9509
```

HTTPS API:

```text
https://YOUR_SERVER_IP:9508
```

For HTTPS test from server:

```bash
curl -k https://127.0.0.1:9508
```

For HTTP test:

```bash
curl http://127.0.0.1:9509
```

## 9. Allow firewall ports

If using UFW:

```bash
ufw allow 9615/tcp
ufw allow 9616/tcp
ufw allow 9508/tcp
ufw allow 9509/tcp
ufw allow 9775/tcp
ufw reload
```

## 10. In Ozeki HTTP API settings

Make sure both are enabled:

```text
Enable HTTPS: checked
HTTPS Port: 9508

Enable HTTP: checked
HTTP Port: 9509
```

Then click **OK**.

Use this setup with **10.4.16**. Do not use **10.4.94** for this Docker setup.
