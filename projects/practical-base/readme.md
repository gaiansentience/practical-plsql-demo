# practical-base

`docker compose up -d` (or `podman-compose up -d`) starts `gvenzl/oracle-free` using `compose.yaml`.

- `scripts/setup/` - mounted as `/container-entrypoint-initdb.d`, runs once on first creation. `01-setup-base.sql` runs `base/.setup.sql`.
- `scripts/startup/` - mounted as `/container-entrypoint-startdb.d`, runs on every startup. `01-startup-base.sql` runs `base/.startup.sql`.
