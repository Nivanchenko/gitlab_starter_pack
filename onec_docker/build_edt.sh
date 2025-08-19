source .env

echo $DOCKER_PASSWORD | docker login -u $DOCKER_LOGIN --password-stdin $DOCKER_REGISTRY_HOST

docker build --build-arg DOCKER_REGISTRY_URL=${DOCKER_REGISTRY_URL} \
  --build-arg BASE_IMAGE=onec_platform \
  --build-arg BASE_TAG=${ONEC_VERSION} \
  --build-arg EDT_VERSION=${EDT_VERSION} \
  -t ${DOCKER_REGISTRY_URL}/onec_edt:${ONEC_VERSION}_${EDT_VERSION} \
  -f docker_edt/Dockerfile .

docker push $DOCKER_REGISTRY_URL/onec_edt:${ONEC_VERSION}_${EDT_VERSION}