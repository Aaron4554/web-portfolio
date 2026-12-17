# Middleware (API) readme
FastAPI sits between the frontend and Postgres so DB creds stay server side and its public surface is small, with allowlisted and read-only access

## Settings
API running as a service (with a service user [portfolio in webdeploy group])\
middleware directory sitting in /opt/portfolio/[staging|portfolio]\
service was created in /etc/systemd/system/dev-portfolio-api.service. After making changes, run `systemctl daemon-reload`

