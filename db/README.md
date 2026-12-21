# Database (backend) readme
While it would be easier to use static links, I wanted to make this site more than a self hosted react frontend.
Link data is stored in PostgreSQL rather than a static JSON file so values are validated by the database, versioned through migrations, and exposed to the API through a least-privilege read-only role.

Backend is two PostgreSQL databases (prod | dev) holding:\
links to: Certification verification, Github Repositories, Github Profile, and Linkedin.\
A resume link table(currently unused).

## Folder structure
```
db/
  |- init/
    |- 01-roles.sh
  |- migrations/
    |-*.sql
  migrate.sh
  seed.sql
  docker-compose.yml
  .env.example
```

## Database structure
Domains:
valid_link: ^(https://[^[:space:]]+|mailto:[^[:space:]]+|/([A-Za-z0-9._~!$&()*+,;=:@%-][^[:space:]]*)?)$ and char_length(VALUE) <= 2048

certifications | projects | social_links | resume

| Column | Data Type | Constraints | Description |
| --- | --- | --- | --- |
| id | integer (identity) | PRIMARY KEY | Unique identifier |
| name | text | NOT NULL UNIQUE | Display name |
| link | valid_link | NOT NULL | Link to the item |
| sort_order | integer | NOT NULL DEFAULT 0 | Ordering within a category |

schema_migrations

| Column | Data Type | Constraints | Description |
| --- | --- | --- | --- |
| filename | text | PRIMARY KEY | name of .sql ran |
| applied_at | timestamptz | NOT NULL | time .sql ran |

## PostgreSQL roles & permissions
portfolio_admin - Read and write permissions\
portfolio_ro - Read only permissions, least privilege account middleware uses

## Runbook

### Prereqs
Docker and Docker Compose. Sudo privileges

```bash
# cd db
cp .env.example .env
vi .env # Edit .env and fill with actual values
sudo docker compose up -d
```

wait until pg_isready
`sudo docker compose exec -T postgres pg_isready -U postgres -h 127.0.0.1 -p 5432 -t 5`

```bash
bash migrate.sh dev_db
bash migrate.sh prod_db
sudo docker compose exec -T postgres psql -h 127.0.0.1 -p 5432 -U portfolio_admin -d dev_db -X -v ON_ERROR_STOP=1 < seed.sql
sudo docker compose exec -T postgres psql -h 127.0.0.1 -p 5432 -U portfolio_admin -d prod_db -X -v ON_ERROR_STOP=1 < seed.sql
```

## Migrate.sh

Migrate.sh applies new migrations from db/migrations/ to the databases\
Internally runs `sudo ... compose exec -T ... <database_name> ... ON_ERROR_STOP=1`\
Both databases hold a 'schema_migrations' table with the names of ran migrations, migrate.sh reads that table and only applies new migrations\

### Usage
`./migrate.sh <database_name>`

---

[db issues](https://github.com/Aaron4554/web-portfolio/issues?q=is%3Aopen+label%3Adb)

[Back to README](../README.md)
