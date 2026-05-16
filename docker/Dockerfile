FROM python:3.12.3-alpine3.19

LABEL org.opencontainers.image.title="InfraGuard AI Demo App" \
      org.opencontainers.image.description="Small non-root HTTP server for infrastructure review demos"

WORKDIR /app

RUN addgroup -S appgroup && adduser -S appuser -G appgroup

COPY --chown=appuser:appgroup <<'EOF' /app/index.html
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

USER appuser

EXPOSE 8080

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget --quiet --spider http://127.0.0.1:8080/ || exit 1

CMD ["python", "-m", "http.server", "8080"]
