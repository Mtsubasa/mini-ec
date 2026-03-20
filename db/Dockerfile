FROM mysql:8.4

COPY db/migrations/*.sql /docker-entrypoint-initdb.d/
COPY db/seeds/*.sql /docker-entrypoint-initdb.d/
