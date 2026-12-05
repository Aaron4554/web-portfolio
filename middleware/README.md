Middleware to accept post requests from frontend, validates user sessions, then sends get request to db.\
Going to be initally written in Python; but could be a good place to try out other languages. Assembly?? :)

## Settings
API running as a service (with a service user [portfolio in webdeploy group])\
middleware directory sitting in /opt/portfolio/[staging|portfolio]\
service was created in /etc/systemd/system/dev-portfolio-api.service. After making changes, run `systemctl daemon-reload`

### TODO
Change from /{category}/{id} to /{category}/{name}
