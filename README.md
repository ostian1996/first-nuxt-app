# Nuxt, from Docker to Kubernetes

This is a learning project. It uses a small [Nuxt 4](https://nuxt.com) app to practice containerizing, securing and deploying an application, first with Docker, then with Kubernetes.

The app is deliberately simple: the point of the project is everything around it.

## Project status

### Done

- **Images**: a development image, and a multi-stage production image that keeps only the build output.
- **Docker Compose**: Nuxt and PostgreSQL, with a shared base configuration and separate settings for development and production.
- **Data**: a named volume keeps the database. In development, the code is mounted into the container with hot reloading.
- **Security**: PostgreSQL reads its password from a secret file. In production, the Nuxt container runs as a non-root user, with a read-only file system and no Linux capabilities.
- **Reliability**: in production, memory and CPU limits, a health check, and an automatic restart if the app exits.
- **Scanning**: the image is checked for known vulnerabilities with Trivy, manually for now.

### Next

- [ ] **Continuous integration**: build, scan and publish the image to GHCR on every `git push`, using GitHub Actions
- [ ] **Deployment**: put the app online behind an HTTPS reverse proxy
- [ ] **Kubernetes basics**: Pods, Deployments and Services on a local cluster
- [ ] **Kubernetes configuration**: ConfigMaps, Secrets, Ingress, separate environments
- [ ] **Kubernetes data and observability**: persistent storage, probes, metrics and logs
- [ ] **Kubernetes in production**: Helm, GitOps with Argo CD, autoscaling

The app does not use the database yet: PostgreSQL is running and reachable, but no page queries it.

## Architecture

```
browser ──► web (Nuxt) ──► db (PostgreSQL 17) ──► pgdata volume
```

Only `web` is accessible from the host machine. `db` can only be reached by the other containers.

| | Development | Production |
|---|---|---|
| URL | http://localhost:3000 | http://localhost:8080 |
| Image | `Dockerfile` | `Dockerfile.prod` |
| Code | mounted from the host | copied into the image |
| Configuration | `.env` | `.env.prod` |

## Getting started

You need Docker with Docker Compose. Node is not required on your machine.

### 1. Create the configuration files

These files contain passwords, so they are not in the repository. Use **the same password** in all three.

`.env`:

```bash
NUXT_PUBLIC_APP_ENV=development
POSTGRES_PASSWORD=change-me
```

`.env.prod`:

```bash
NUXT_PUBLIC_APP_ENV=production
POSTGRES_PASSWORD=change-me
```

Then the secret read by PostgreSQL:

```bash
mkdir secrets && chmod 700 secrets
echo "change-me" > secrets/db_password.txt
```

Choose the password before the first start, because PostgreSQL sets it when the database is created. Avoid special characters such as `@`, `/` or `:`, which would break the connection URL.

### 2. Start the app

In development:

```bash
docker compose up -d --build
```

In production:

```bash
alias prod='docker compose --env-file .env.prod -p nuxt-prod -f compose.yaml -f compose.prod.yaml'
prod up -d --build
```

### 3. Check and stop

| | Development | Production |
|---|---|---|
| Status | `docker compose ps` | `prod ps` |
| Logs | `docker compose logs -f web` | `prod logs -f web` |
| Stop | `docker compose down` | `prod down` |

`down` keeps your data. Adding `-v` **deletes the database**.

## Project structure

| File | Purpose |
|---|---|
| `app/` | Nuxt application code |
| `Dockerfile` | development image |
| `Dockerfile.prod` | production image |
| `Dockerfile.alpine` | smaller production variant, based on Alpine |
| `compose.yaml` | shared base: services, volume, secret |
| `compose.override.yaml` | development settings, loaded automatically |
| `compose.prod.yaml` | production settings |
