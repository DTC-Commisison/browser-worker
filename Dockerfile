FROM ghcr.io/browserless/multi:latest

ENV PORT=3000
ENV CONCURRENT=5
ENV TIMEOUT=60000
ENV QUEUE_LENGTH=10
ENV CHROMIUM_FLAGS="--disable-dev-shm-usage --no-sandbox --disable-setuid-sandbox --disable-features=site-per-process --enable-features=HTMLInCanvas --enable-blink-features=CanvasDrawElement"

EXPOSE 3000
