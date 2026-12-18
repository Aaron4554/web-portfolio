# Middleware (API) readme
FastAPI sits between the frontend and Postgres so DB creds stay server side and its public surface is small, with allowlisted and read-only access

## Settings
API running as a service (with a service user [portfolio in webdeploy group])\
middleware directory sitting in /opt/portfolio/API/[staging|portfolio]\
service was created in /etc/systemd/system/[dev|prod]-portfolio-api.service. After making changes, run `systemctl daemon-reload`

## Folder structure
```
middleware/
| - .env.example
| - README.md
| - main.py
| - requirements.txt
```

## Runtime
API lifespan opens and closes and AsyncConnectionPool as the portfolio_ro (read-only) account with min,max of 1,5.

## Security
A cateogry allow list\
sql.Identifier wrapper for category querries\
%s params for ids\
Uses a read-only PostgreSQL user account\

## Runbook

### Prereqs
* Reachable postgres instance
* no existing .venv
* nothing running on port 8000 | check with `ss -tulnp | grep "8000"`

```bash
cd middleware
cp .env.example .env
vi .env
python -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

To test if the app is working without a service &darr;
```bash
cd middleware
source .venv/bin/activate
python main.py 8000 &
SRV_PID=$!
sleep 3
curl http://localhost:8000/health
# should return {"status": "healthy"}
curl http://localhost:8000/health/db
# should return {"database": "<prod_db or dev_db>", "user": "portfolio_ro"}
kill $SRV_PID
```

or

terminal 1
```bash

cd middleware
source .venv/bin/activate
python main.py 8000
```

terminal 2
```bash
curl http://localhost:8000/health
# should return {"status": "healthy"}
curl http://localhost:8000/health/db
# should return {"database": "<prod_db or dev_db>", "user": "portfolio_ro"}
```

## Endpoints

### /
returns: JSON: {"message": "API is running"}

### /health
returns: JSON: {"status": "healthy"}

### /health/db
returns: If not None: JSON: {"database": "<prod_db or dev_db>", "user": "portfolio_ro"}
if None: Runtime error "Database health check returned no results"

### /{category}
returns: If input is in allowed_tables array: JSON: {"link1", "link2", "linkN"}, ordered by id
if not in allowed_tables: 404 HTTPException "Category {category} not found"

### /{category}/{id}
returns: If input in allowed_tables && link is in category: JSON: {"link"}
if input in allowed_tables but link not found: 404 HTTPException "No link found for {id} in table {category}"
if not in allowed_tables: 404 HTTPException "Category {category} not found"
