
#!/usr/bin/env bash

set -e

if [[ -z "${DB_NAME:-}" ]]; then
    echo "Erreur : chargez d'abord scripts/params.sh"
    exit 1
fi

read -r -s -p "Mot de passe PostgreSQL : " POSTGRES_PASSWORD
echo

kubectl create secret generic db-secret \
    --from-literal=POSTGRES_USER=isi \
    --from-literal=POSTGRES_PASSWORD="$POSTGRES_PASSWORD" \
    --from-literal=POSTGRES_DB="$DB_NAME" \
    --dry-run=client -o yaml | kubectl apply -f -

unset POSTGRES_PASSWORD

echo "Secret db-secret créé."
