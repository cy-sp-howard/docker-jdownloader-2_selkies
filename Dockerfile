FROM lscr.io/linuxserver/chrome

ARG JDOWNLOADER_URL=https://installer.jdownloader.org/JDownloader.jar

# title
ENV TITLE="JDownloader 2" \
    MYJDOWNLOADER_EMAIL= \
    MYJDOWNLOADER_PASSWORD= \
    MYJDOWNLOADER_DEVICE_NAME= \
    JDOWNLOADER_HEADLESS=0 \
    JDOWNLOADER_MAX_MEM=

RUN \
  mkdir -p /defaults && \
  mkdir -p /usr/share/man/man1 && \
  curl -L -o /defaults/JDownloader.jar ${JDOWNLOADER_URL} && \
  apt-get update && \
  apt-get install -y \
    moreutils \
    openjdk-21-jre && \
  echo "**** cleanup ****" && \
  apt-get autoclean && \
  rm -rf \
    /config/.cache \
    /var/lib/apt/lists/* \
    /var/tmp/* \
    /tmp/*

# add local files
COPY icon.png /usr/share/selkies/www/icon.png
COPY root /

# ports and volumes
EXPOSE 3129

VOLUME ["/output"]

LABEL org.opencontainers.image.title="jdownloader-2_selkies" \
      org.opencontainers.image.version="0.0.1" \
      org.opencontainers.image.source="https://github.com/cy-sp-howard/docker-jdownloader-2_selkies" \
      maintainer="cy-sp-howard"
