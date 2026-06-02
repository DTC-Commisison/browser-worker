# MONOREPO DEVELOPMENT COPY — canonical deployment source is DTC-Commisison/browser-worker
# Changes here are synced via .github/workflows/sync-decomposed-repos.yml
FROM ghcr.io/browserless/multi:latest

ENV PORT=3000
ENV CONCURRENT=5
ENV TIMEOUT=60000
ENV QUEUE_LENGTH=10

# Fix for ENG-276: headless Chrome SPA instability in containerised environments.
# --disable-dev-shm-usage prevents /dev/shm exhaustion on Railway (limited shared memory).
# --no-sandbox + --disable-setuid-sandbox required for non-root container execution.
# --disable-features=site-per-process prevents frame detach on SPA top-level navigations.
ENV CHROMIUM_FLAGS="--disable-dev-shm-usage --no-sandbox --disable-setuid-sandbox --disable-gpu --disable-background-networking --disable-default-apps --disable-extensions --disable-sync --no-first-run --disable-features=site-per-process"

EXPOSE 3000
