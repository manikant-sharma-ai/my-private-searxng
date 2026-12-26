FROM ghcr.io/searxng/searxng:latest
COPY settings.yml /etc/searxng/settings.yml
COPY limiter.toml /etc/searxng/limiter.toml
ENV FORCE_OWNERSHIP=true
EXPOSE 8080
