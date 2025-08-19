mkdir -p ./certs
openssl req -x509 -newkey rsa:4096 -nodes -days 365 \
  -keyout ./certs/registry.key \
  -out ./certs/registry.crt \
  -subj "/CN=localhost"