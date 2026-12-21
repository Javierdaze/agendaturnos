# AgendaTurnos

Portal web de información y solicitud de horas médicas.
Muestra especialidades, horarios simulados, un formulario no funcional y el estado del servicio.
Es una página estática servida con Nginx dentro de Docker.

## Requisitos

- Docker Desktop iniciado
- Git y navegador web

## Ejecutar

```bash
docker compose up -d --build
docker compose ps
```

Abrir http://localhost:8080 y http://localhost:8080/verificacion.html

## Ver logs y métricas

```bash
docker logs agendaturnos
docker stats --no-stream agendaturnos
```

## Detener

```bash
docker compose down
```

## Pipeline

El workflow `.github/workflows/ci-cd.yml` se ejecuta en push y pull request:

- **build**: construye la imagen Docker
- **test**: revisa el contenido y la ruta `verificacion.html`
- **deploy**: despliegue simulado con Docker Compose, solo en `main`

## Estructura

```
src/                 index.html, styles.css, verificacion.html
Dockerfile
compose.yaml
.github/workflows/ci-cd.yml
```
