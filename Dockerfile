# syntax=docker/dockerfile:1

FROM ghcr.io/linuxserver/baseimage-selkies:kali

# set version label
ARG BUILD_DATE
ARG VERSION
LABEL build_version="Linuxserver.io version:- ${VERSION} Build-date:- ${BUILD_DATE}"
LABEL maintainer="thelamer"

# title
ENV TITLE="Kali Linux" \
    PIXELFLUX_WAYLAND=true \
    QT_QPA_PLATFORMTHEME=kde

RUN \
  echo "**** add icon ****" && \
  curl -o \
    /usr/share/selkies/www/icon.png \
    https://raw.githubusercontent.com/linuxserver/docker-templates/master/linuxserver.io/img/kali-logo.png && \
  echo "**** install packages ****" && \
  apt-get update && \
  DEBIAN_FRONTEND=noninteractive \
  apt-get install -y --no-install-recommends \
    autopsy \
    cargo \
    cutycapt \
    dirbuster \
    dolphin \
    faraday \
    fern-wifi-cracker \
    guymager \
    gwenview \
    hydra \
    kali-desktop-kde \
    kali-linux-default \
    kali-tools-top10 \
    kate \
    kde-config-gtk-style \
    kdialog \
    kfind \
    kio-extras \
    knewstuff-dialog \
    konsole \
    ksystemstats \
    kwin-addons \
    kwin-style-aurorae \
    kwin-x11 \
    legion \
    ophcrack \
    ophcrack-cli \
    papirus-icon-theme \
    pipewire \
    plasma-desktop \
    plasma-workspace \
    qml-module-qt-labs-platform \
    qt6-style-kvantum \
    qt6-svg-plugins \
    sqlitebrowser \
    synaptic \
    systemsettings \
    wireplumber \
    xdg-desktop-portal \
    xdg-desktop-portal-kde \
    xdg-user-dirs \
    xsettingsd \
    xwayland && \
  cargo install \
    wl-clipboard-rs-tools && \
  echo "**** replace wl-clipboard with rust ****" && \
  mv \
    /config/.cargo/bin/wl-* \
    /usr/bin/ && \
  echo "**** kde tweaks ****" && \
  setcap -r \
    /usr/bin/kwin_wayland && \
  rm -f \
    /usr/share/dbus-1/system-services/org.freedesktop.UDisks2.service && \
  echo "**** cleanup ****" && \
  apt-get autoclean && \
  rm -rf \
    /config/.cache \
    /config/.cargo \
    /var/lib/apt/lists/* \
    /var/tmp/* \
    /tmp/*

# add local files
COPY /root /
COPY --from=ghcr.io/linuxserver/selkies-layers:amd64-kali-kwin / /

# ports and volumes
EXPOSE 3001
VOLUME /config
