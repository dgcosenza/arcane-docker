# Troubleshooting

Maintained by **Daniel G. Cosenza from FNX Labs**. Back to the [README](https://github.com/dgcosenza/arcane-docker#readme).

- **Permission denied accessing `/var/run/docker.sock`:** The container runs strictly rootless as UID/GID `10001:10001` (`arcane`). Either route Docker API traffic through a Docker socket proxy (`DOCKER_HOST=tcp://docker-socket-proxy:2375`, recommended) or pass `--group-add "$(stat -c '%g' /var/run/docker.sock)"` when mounting the local Unix socket.
- **Permission denied writing `/app/data/arcane.db`:** Ensure the persistent volume or bind-mounted host directory mapped to `/app/data` is owned by UID/GID `10001:10001` (`chown 10001:10001 /path/to/arcane-data`).
- **Startup error `legacy environment variables are no longer read`:** Arcane v3 requires the `ARCANE_` prefix on configuration variables (for example, rename `ENCRYPTION_KEY` to `ARCANE_ENCRYPTION_KEY`, `DATABASE_URL` to `ARCANE_DATABASE_URL`, and remove retired `JWT_SECRET`).
- **Startup error `ARCANE_ENCRYPTION_KEY passphrase must be at least 32 characters`:** Generate a full 32-byte key with `openssl rand -base64 32` and pass it via `ARCANE_ENCRYPTION_KEY` or `ARCANE_ENCRYPTION_KEY_FILE`.
- **Readiness probe `/api/health/ready` returns `503 Service Unavailable`:** `/api/health/ready` checks both the database and local Docker daemon connectivity. When running a manager-only instance without a local Docker socket (managing remote agents), set `ARCANE_LOCAL_DOCKER_ENABLED=false`.
- **Reverse proxy client IP or redirect scheme issues:** Set `ARCANE_APP_URL=https://your-domain.example` and configure `ARCANE_TRUSTED_PROXIES` with the exact CIDR range(s) of your reverse proxy so `X-Forwarded-*` headers are trusted safely.
