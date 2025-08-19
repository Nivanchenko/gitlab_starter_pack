source .env

echo $DOCKER_PASSWORD | docker login -u $DOCKER_LOGIN --password-stdin $DOCKER_REGISTRY_HOST

docker build --build-arg DOCKER_REGISTRY_URL=${DOCKER_REGISTRY_URL} \
  --build-arg BASE_IMAGE=onec_base \
  --build-arg BASE_TAG=latest \
  --build-arg ONEC_VERSION=${ONEC_VERSION} \
  -t ${DOCKER_REGISTRY_URL}/onec_platform:${ONEC_VERSION} \
  -f docker_platform/Dockerfile .

docker push $DOCKER_REGISTRY_URL/onec_platform:${ONEC_VERSION}