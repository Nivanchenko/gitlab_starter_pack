source .env

echo $DOCKER_PASSWORD | docker login -u $DOCKER_LOGIN --password-stdin $DOCKER_REGISTRY_HOST

docker build --build-arg DOCKER_REGISTRY_URL=library \
  --build-arg BASE_IMAGE=ubuntu \
  --build-arg BASE_TAG=20.04 \
  -t ${DOCKER_REGISTRY_URL}/onec_base:latest \
  -f docker_base/Dockerfile .

docker push $DOCKER_REGISTRY_URL/onec_base:latest