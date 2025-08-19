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

# Устанавливаем платформу
ARG ONEC_VERSION

COPY ./distr/setup-full-$ONEC_VERSION-x86_64.run /tmp/setup-full.run

RUN chmod 755 /tmp/setup-full.run \
  && chmod +x /tmp/setup-full.run \
  && /tmp/setup-full.run --mode unattended --enable-components server,client_full,server_admin,ru \
  && rm /tmp/setup-full.run

# Основновной образ
FROM ${DOCKER_REGISTRY_URL}/${BASE_IMAGE}:${BASE_TAG}

# Готовим платформу
ARG ONEC_VERSION
COPY --from=installer /opt/1cv8 /opt/1cv8
ENV PATH="/opt/1cv8/x86_64/$ONEC_VERSION/:$PATH"
RUN echo "DisableUnsafeActionProtection=.*" > /opt/1cv8/conf/conf.cfg