# AgendaTurnos

Portal web estático (Nginx en Docker) de información y solicitud de horas médicas. Datos simulados.

## Ejecución local
Requiere Docker Desktop.

    docker compose up -d --wait
    docker compose ps
    sh tests/probar.sh http://localhost:8080
    docker compose down

- Portal: http://localhost:8080
- Verificación: http://localhost:8080/verificacion.html

Si el puerto 8080 está ocupado, copie `.env.example` como `.env` y cambie `APP_PORT`.

## Pipeline
`.github/workflows/ci-cd.yml`: en pull request ejecuta `build` y `test`; en push a `main` ejecuta además `deploy` (simulado en el runner).
