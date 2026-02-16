FROM digdag/digdag-python:3.9

LABEL maintainer="Tatsuo Kawasaki <kawasaki@wwing.net>" \
      version="1.0.1" \
      description="GitHub Action for deploying Treasure Workflow projects to Treasure Data CDP"

# Copy entrypoint script with executable permission
COPY --chmod=755 entrypoint.sh /entrypoint.sh

# Set entrypoint
ENTRYPOINT ["/entrypoint.sh"]
