Middleware to accept post requests from frontend, validates user sessions, then sends get request to db.\
Going to be initally written in Python; but could be a good place to try out other languages. Assembly?? :)

## Settings
API running as a service (with a service user [portfolio in webdeploy group])\
middleware directory sitting in /opt/portfolio/[staging|portfolio]\
service was created in /etc/systemd/system/dev-portfolio-api.service. After making changes, run `systemctl daemon-reload`

### TODO
Getting an error `AsyncConnectionPool deprecated use await pool.open()`. After changing main.py:50 to `pool = await pool.open` gets the error: `cannot access local variable 'pool' where it is not associated with a value`. And I don't want to dig into it this late tonight.
