FROM python:latest

LABEL org.opencontainers.image.title="InfraGuard AI Demo App" \
      org.opencontainers.image.description="Intentionally risky demo HTTP server for infrastructure review testing"

WORKDIR /app

# Intentionally risky for demo: mutable base image tag, no healthcheck, and container runs as root.
COPY <<'EOF' /app/index.html
<!doctype html>
<html lang="en">
  <head>
    <meta charset="utf-8">
    <title>InfraGuard AI Demo</title>
  </head>
  <body>
    <h1>InfraGuard AI Demo App</h1>
    <p>This container is intentionally simple and contains no secrets.</p>
  </body>
</html>
EOF

EXPOSE 8080

CMD ["python", "-m", "http.server", "8080"]
