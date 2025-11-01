set -e
NAME="kunbernetes-demo-api"
USERNAME="anantha1408"
IMAGE="$USERNAME/$NAME:latest"

echo "building docker image..."
docker build -t $IMAGE .

echo "Pushing image to Docker hub"
docker push $IMAGE

echo "Applying kubernetes manifests..."

kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml

echo "Getting pods"
kubectl get services

echo "Fetching the main service"
kubectl get services $NAME-service