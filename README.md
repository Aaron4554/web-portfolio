# A web portfolio built with a React, Typescript, Oxlint frontend. Python middleware, and a PostgreSQL database.
Development - staging.ajrtech.dev\
Production - portfolio.ajrtech.dev\
Domain: ajrtech.dev - Cloudflare

## Folder structure
```
|- db  # PostgreSQL Database
|- frontend # React
|- middleware # Python FastAPI for frontend <-> db
|- assets # Readme assets
```
## CICD
Github runner:
On push. Runner pulls code, cd's to the deployment path, pulls down changes, npm install, npm run dev -- --host

## Services
### Nginx
Add Nginx config information here :)
### API
Add API config information here :)
### Actions runner
Add Actions runner config information here :)

## Toplogies
Basic Topolgy\
![Basic topology](./assets/basic_topology.png)

## Learning notes
WSL2 was preventing the site from being reachable. (due to firewall)\
After changing the setting to a service. use `systemctl daemon-reload`.

## TODO
In no particular order
1. When user clicks a link (LinkedIn, Github, Email, Github), collect UID from header, send get request to a middleware API (inside /web-portfolio/middleware) that then sends a get request to a backend (inside /web-portfolio/backend) backend is going to be a postgreSQL database
2. Make staging.ajrtech.dev exclusivly available if VPN enabled back to home server.
3. Containerize the site. :)
4. middleware/main.py uses uvicorn run to start the run main.py on 127.0.0.1 port 8000. Both API services do that.... meaning either prod or dev services can run. Possibly change main.py to pass a port parameter to use.
