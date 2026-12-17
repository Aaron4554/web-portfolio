# Middleware (API) readme
FastAPI sits between the frontend and Postgres so DB creds stay server side and its public surface is small, with allowlisted and read-only access

## Settings
API running as a service (with a service user [portfolio in webdeploy group])\
middleware directory sitting in /opt/portfolio/[staging|portfolio]\
service was created in /etc/systemd/system/dev-portfolio-api.service. After making changes, run `systemctl daemon-reload`

## Endpoints

### /
returns: API is running message

### /health
returns: "healthy"

### /health/db
returns: If not None: database: <prod_db or dev_db> && user <which user the API is using> as JSON
if None: Runtime error "Database health check returned no results"

### /{category}
returns: If input is in allowed_tables array: all links in category as JSON, ordered by id
if not in allowed_tables: 404 HTTPException Category <input> not found

### /{category}/{id}
returns: If input in allowed_tables && link is in category: link
if input in allowed_tables but link not found: 404 HTTPException "No link found for {id} in table {category}"
if not in allowed_tables: 404 HTTPException "Category {category} not found"
