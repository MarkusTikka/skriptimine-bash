#!/bin/bash

# Simple MySQL database backup script
# Used for scripting course Git/GitHub demo

FILE=minime.sql.$(date +"%Y%m%d")
DATABASE=wordpress
USER=wordpressuser
PASS=markustikka

unalias rm 2>/dev/null
rm -f ${FILE} ${FILE}.gz

mysqldump --opt --user=${USER} --password=${PASS} ${DATABASE} > ${FILE}

gzip ${FILE}

echo "Backup created:"
ls -l ${FILE}.gz
