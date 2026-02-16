FROM digdag/digdag-python:3.9

LABEL maintainer="Tatsuo Kawasaki <kawasaki@wwing.net>" \
      version="1.0.0" \
      description="GitHub Action for deploying Treasure Workflow projects to Treasure Data CDP"

# Copy entrypoint script
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

# Set entrypoint
ENTRYPOINT ["/entrypoint.sh"]
