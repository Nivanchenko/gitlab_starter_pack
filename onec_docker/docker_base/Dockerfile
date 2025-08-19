ARG DOCKER_REGISTRY_URL
ARG BASE_IMAGE
ARG BASE_TAG

# Установщик
FROM ubuntu:20.04 as installer

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        unzip \
        ca-certificates \
        curl \
        locales \
        libgtk2.0-0 \
        libxxf86vm1 \
        libxtst6 \
        libasound2 \
        java-common \
    && locale-gen ru_RU.UTF-8 \
    && localedef -i ru_RU -c -f UTF-8 -A /usr/share/locale/locale.alias ru_RU.UTF-8 \
    && rm -rf  \
        /var/lib/apt/lists/* \
        /var/cache/debconf 

ENV LANG=ru_RU.UTF-8 \
    LANGUAGE=ru_RU:ru \
    LC_ALL=ru_RU.UTF-8

# Качаем и распаковываем oscript
RUN curl -o os.zip https://oscript.io/downloads/2_0_0-rc_4/OneScript-2.0.0-rc4-linux-x64.zip
RUN unzip -q -d /tmp/oscript os.zip && rm os.zip

# Основновной образ
FROM ${DOCKER_REGISTRY_URL}/${BASE_IMAGE}:${BASE_TAG}

# Настроим таймзону
ENV TZ="Europe/Moscow"
RUN ln -snf /usr/share/zoneinfo/$TZ /etc/localtime && echo $TZ > /etc/timezone

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        ca-certificates \
        libicu-dev \
        libgssapi-krb5-2 \
        libcups2 \
        libgtk-3-0 \
        libxxf86vm1 \
        libsm6 \
        libwebkit2gtk-4.0-37 \
        xvfb \
        locales \
        libxtst6 \
        libasound2 \
        java-common \
        libswt-gtk-4-jni \
    && locale-gen ru_RU.UTF-8 \
    && localedef -i ru_RU -c -f UTF-8 -A /usr/share/locale/locale.alias ru_RU.UTF-8 \
    && rm -rf  \
        /var/lib/apt/lists/* \
        /var/cache/debconf 

ENV LANG=ru_RU.UTF-8 \
    LANGUAGE=ru_RU:ru \
    LC_ALL=ru_RU.UTF-8 \
    DISPLAY=:99

# Готовим оскрипт
ENV OSCRIPTPATH=/opt/oscript
ENV OSCRIPTBIN=$OSCRIPTPATH/bin
ENV PATH="$OSCRIPTBIN:$PATH"

COPY --from=installer /tmp/oscript $OSCRIPTPATH

RUN find $OSCRIPTPATH -type d -exec chmod 755 {} \; \
    && find $OSCRIPTPATH -type f -exec chmod 644 {} \; \
    && chmod +x "$OSCRIPTBIN/oscript" \
    && chmod +x "$OSCRIPTBIN/opm" \
    && opm install vanessa-runner add vanessa-automation-single

# Настроим виртуальный экран, что бы 1с могла запускаться с граф интерфейсом.
CMD Xvfb :99 -screen 0 1024x768x24 &

#### 
# VNC для отладки, что бы можно подключится и посмотреть

# RUN apt-get update && apt-get install -y --no-install-recommends \
#   xfce4-goodies \
#   tightvncserver \
#   xfce4 \
#   expect \
#   vim \
#   vifm \
#   xserver-xorg \
#   xserver-xorg-core \
#   dbus-x11 \
#   xfonts-base \          
#   xfonts-100dpi \        
#   xfonts-75dpi \         
#   xfonts-cyrillic \      
#   xfonts-scalable

# COPY ./vnc/entrypoint.sh /tmp/entrypoint.sh
# COPY ./vnc/setup_vnc.sh /tmp/setup_vnc.sh

# RUN chmod 755 /tmp/entrypoint.sh \
#   && chmod +x /tmp/entrypoint.sh \
#   && chmod 755 /tmp/setup_vnc.sh \
#   && chmod +x /tmp/setup_vnc.sh

# ENTRYPOINT [ "/tmp/entrypoint.sh" ]
####