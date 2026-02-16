FROM python:3.9-slim

LABEL maintainer="Tatsuo Kawasaki <kawasaki@wwing.net>" \
      version="1.0.3" \
      description="GitHub Action for deploying Treasure Workflow projects to Treasure Data CDP"

# Install digdag
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    curl \
    openjdk-21-jre-headless && \
    curl -o /usr/local/bin/digdag --create-dirs -L "https://dl.digdag.io/digdag-latest" && \
    chmod +x /usr/local/bin/digdag && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Copy entrypoint script with executable permission
COPY --chmod=755 entrypoint.sh /entrypoint.sh

# Set entrypoint
ENTRYPOINT ["/entrypoint.sh"]
