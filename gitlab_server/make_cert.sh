mkdir -p ./certs

openssl genrsa -out certs/registry.key 4096
openssl req -new -key certs/registry.key -out certs/registry.csr -subj "/CN=gitlab-issuer"
openssl x509 -req -days 365 -in certs/registry.csr -signkey certs/registry.key -out certs/registry.crt

# Установите правильные права
chmod 644 certs/*