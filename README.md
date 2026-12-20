# Lab 13 Git : Maîtriser les Registres Docker — Docker Hub et GHCR

Dépôt : `https://github.com/lahsainiyassine/lab13-git`

Application `mon-app-devops` packagée (`Dockerfile` + `index.html`), script complet Docker Hub & GHCR (`scripts/publish-registries.sh` : `login`, `tag` semver, `push`, `rmi`, `pull`), et publication automatisée vers `ghcr.io` via `.github/workflows/ghcr-publish.yml`.

## Commandes principales

```bash
bash -n scripts/publish-registries.sh
docker build -t mon-app:dev .
docker tag mon-app:dev ghcr.io/lahsainiyassine/mon-app-devops:1.0.0
```

## Captures d'écran d'exécution

### 1. Application statique `index.html` packagée dans l'image Nginx
![Application statique `index.html` packagée dans l'image Nginx](screenshots/01-app-mon-app-devops.png)

### 2. Workflow GitHub Actions de publication vers `ghcr.io`
![Workflow GitHub Actions de publication vers `ghcr.io`](screenshots/02-workflow-ghcr-automatise.png)

### 3. Commandes Docker Hub / GHCR et validation `bash -n`
![Commandes Docker Hub / GHCR et validation `bash -n`](screenshots/03-script-dockerhub-et-ghcr.png)
