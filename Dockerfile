FROM debian:bookworm-slim
ARG TARGETARCH
ARG AIONUI_TAG=v2.1.47-final
ARG AIONUI_VERSION=2.1.47
RUN apt-get update \
  && apt-get install -y --no-install-recommends curl ca-certificates tar gzip \
  && rm -rf /var/lib/apt/lists/*
WORKDIR /opt/aionui-web
# Release usa tag v2.1.47-final, arquivo usa versao 2.1.47; arch: arm64 | x86_64
RUN ARCH="x86_64"; if [ "$TARGETARCH" = "arm64" ]; then ARCH="arm64"; fi \
  && TARBALL="aionui-web-${AIONUI_VERSION}-linux-${ARCH}.tar.gz" \
  && curl -fsSL -o "/tmp/$TARBALL" "https://github.com/iOfficeAI/AionUi/releases/download/${AIONUI_TAG}/$TARBALL" \
  && curl -fsSL -o "/tmp/$TARBALL.sha256" "https://github.com/iOfficeAI/AionUi/releases/download/${AIONUI_TAG}/$TARBALL.sha256" \
  && cd /tmp && sha256sum -c "$TARBALL.sha256" \
  && tar -xzf "$TARBALL" -C /opt \
  && chmod +x /opt/aionui-web/aionui-web \
  && rm -f /tmp/$TARBALL*
EXPOSE 3000
CMD ["/opt/aionui-web/aionui-web", "start", "--remote", "--port", "3000", "--data-dir", "/data"]
