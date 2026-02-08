FROM ghcr.io/ssmirr/conduit/conduit:latest

USER root

# Install curl for testing
RUN apt-get update && apt-get install -y \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Copy entrypoint script
COPY entrypoint-conduit.sh /entrypoint-conduit.sh
RUN chmod +x /entrypoint-conduit.sh

# Keep as root for runuser to work
WORKDIR /home/conduit

ENTRYPOINT ["/entrypoint-conduit.sh"]
CMD ["start", "-b", "-1", "-m", "1000"]
