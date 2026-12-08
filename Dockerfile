# docker buildx imagetools inspect eclipse-temurin:25.0.5.1_2-jdk-resolute
FROM eclipse-temurin:27.0.1.1_4-jdk-resolute@sha256:3240edc68020ae7017f807988f1cae752b5d083879a351c1f28dc6b270a084a2

LABEL org.opencontainers.image.authors="yoshinorin"

RUN apt update -y \
  && apt upgrade -y \
  && apt install --no-install-recommends -y zip unzip bash curl \
  && ln -sf bash /bin/sh

# https://github.com/sdkman/sdkman-cli/issues/923#issuecomment-862979051
RUN curl -s "https://get.sdkman.io" | bash \
  && echo "sdkman_auto_complete=false" >> "$HOME/.sdkman/etc/config" \
  && echo "sdkman_curl_connect_timeout=30" >> "$HOME/.sdkman/etc/config" \
  && echo "sdkman_curl_max_time=60" >> "$HOME/.sdkman/etc/config" \
  && chmod +x "$HOME/.sdkman/bin/sdkman-init.sh" \
  && source "$HOME/.sdkman/bin/sdkman-init.sh" \
  && sdk install scala 3.9.0 \
  && rm -rf "$HOME/.sdkman" \
  && apt autoremove -y \
  && apt clean \
  && rm -rf /var/lib/apt/lists/*