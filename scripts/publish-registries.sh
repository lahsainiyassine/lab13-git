#!/usr/bin/env bash
# Script du Lab 13 : Docker Hub & GHCR (authentification, tag, push, suppression & pull)
set -e
echo "=== 1. Construction de l'image locale ==="
docker build -t mon-app:dev .

echo "=== 2. Publication sur Docker Hub (versions 1.0, 1.1, latest) ==="
docker login
docker tag mon-app:dev lahsainiyassine/mon-app-devops:1.0
docker push lahsainiyassine/mon-app-devops:1.0
docker tag mon-app:dev lahsainiyassine/mon-app-devops:latest
docker push lahsainiyassine/mon-app-devops:latest

echo "=== 3. Nettoyage local et re-téléchargement ==="
docker rmi lahsainiyassine/mon-app-devops:1.0 lahsainiyassine/mon-app-devops:latest
docker pull lahsainiyassine/mon-app-devops:1.0

echo "=== 4. Publication sur GitHub Container Registry (GHCR) ==="
docker login ghcr.io
docker tag mon-app:dev ghcr.io/lahsainiyassine/mon-app-devops:1.0.0
docker push ghcr.io/lahsainiyassine/mon-app-devops:1.0.0
