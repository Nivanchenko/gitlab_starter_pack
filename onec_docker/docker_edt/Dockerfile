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

# Устанавливаем EDT
ARG EDT_VERSION

COPY ./distr/1c_edt_distr_offline_${EDT_VERSION}_linux_x86_64.tar.gz /tmp/1c_edt_distr_offline_linux_x86_64.tar.gz
COPY ./distr/java_installer.deb /tmp/java_installer.deb

RUN apt install /tmp/java_installer.deb -y \
  && rm /tmp/java_installer.deb

RUN mkdir -p /tmp/edt_installer \
  && tar -xzvf /tmp/1c_edt_distr_offline_linux_x86_64.tar.gz -C /tmp/edt_installer \
  && rm /tmp/1c_edt_distr_offline_linux_x86_64.tar.gz \
  && /tmp/edt_installer/1ce-installer-cli install all --ignore-hardware-checks --ignore-signature-warnings \
  && rm -rf /tmp/edt_installer \
  && ln -s $(dirname $(find /opt/1C/1CE -name 1cedtcli)) /opt/1C/1CE/components/1cedtcli

# Основновной образ
FROM ${DOCKER_REGISTRY_URL}/${BASE_IMAGE}:${BASE_TAG}

# Готовим EDT
COPY --from=installer /opt/1C /opt/1C
ENV PATH="/opt/1C/1CE/components/1cedtcli:$PATH"
COPY --from=installer /usr/lib/jvm/ /usr/lib/jvm/
COPY --from=installer /usr/bin/java /usr/bin/java
COPY --from=installer /etc/alternatives/java /etc/alternatives/java
ENV JAVA_HOME=/usr/lib/jvm/zulu-fx-17-amd64
ENV LD_LIBRARY_PATH=/usr/lib:$JAVA_HOME/lib:$JAVA_HOME/lib/server:$LD_LIBRARY_PATH