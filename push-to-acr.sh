
set -euo pipefail
ACR="mytestmarcus"
IMAGE="myapp:1.0"

echo ">> Azure login (falls nötig): az login"
echo ">> ACR Login"
az acr login -n "$ACR"

echo ">> Build local image"
docker build -t "$IMAGE" .

echo ">> Tag image for ACR"
docker tag "$IMAGE" "$ACR.azurecr.io/$IMAGE"

echo ">> Push image to ACR"
docker push "$ACR.azurecr.io/$IMAGE"

echo ">> Done. Update already set in kubernetes/deployment.yaml: image: $ACR.azurecr.io/$IMAGE"
