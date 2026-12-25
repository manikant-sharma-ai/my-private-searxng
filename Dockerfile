FROM ghcr.io/searxng/searxng:latest

# Copy custom configuration
COPY settings.yml /etc/searxng/settings.yml
COPY limiter.toml /etc/searxng/limiter.toml

# Ensure correct ownership handling in containerized environments
ENV FORCE_OWNERSHIP=true

# SearXNG listens on port 8080 by default
EXPOSE 8080

# Use tini as the init process and the official entrypoint.
# This preserves Render's dynamic $PORT and environment variable handling.
ENTRYPOINT ["/sbin/tini", "--", "/usr/local/searxng/entrypoint.sh"]
