#!/bin/bash
docker compose exec -T db psql -U odoo -d postgres \
    -c "ALTER USER odoo WITH PASSWORD '$(awk -F= '$1 == "DB_PASSWORD" {print $2}' .env)';"
docker compose up -d --force-recreate odoo
docker compose logs -f odoo
