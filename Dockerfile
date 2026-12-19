FROM postgres:latest

HEALTHCHECK --interval=10s --timeout=5s --start-period=10s --retries=5 \
  CMD ["/bin/sh", "-c", "pg_isready -U \"$POSTGRES_USER\" -d \"$POSTGRES_DB\" || exit 1"]

SHELL ["/bin/bash", "-c"]
