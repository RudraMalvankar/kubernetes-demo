#!/bin/sh

set -e

NAME="kubernetes-demo-api"
USERNAME="rudratest"
IMAGE="$USERNAME/$NAME:latest"

echo "Building Docker image..."
docker build -t $IMAGE .

echo "Pushing Docker image to registry..."
docker push $IMAGE

echo "Applying Kubernetes manifests..."
kubectl apply -f k8s/deployment.yml
kubectl apply -f k8s/service.yml

echo "Getting pods..."
kubectl get pods

echo "Getting services..."
kubectl get services

echo "Fetching service..."
kubectl get service devops-kubernetes-api-service