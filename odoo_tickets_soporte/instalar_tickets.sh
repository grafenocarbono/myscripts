#!/bin/bash
git clone --depth 1 --branch 19.0 https://github.com/OCA/helpdesk.git oca-helpdesk

# si dice que ya exista actualizala con el siguiente comando:
#   git -C ~/myscripts/odoo/oca-helpdesk pull


docker compose up -d --force-recreate odoo

echo "activa el modo desarrollador, abre Aplicaciones, elige Actualizar lista de aplicaciones, busca Helpdesk Management e
  instálalo."