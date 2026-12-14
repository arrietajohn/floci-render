# Floci AWS on Render

Emulador AWS 100% open-source (MIT), sin cuenta ni auth token, desplegado en Render sobre la imagen oficial `floci/floci:latest`.

- **Endpoint de salud:** `/_floci/health` y `/_floci/init`
- **Servicios Docker-in-Docker** (`lambda`, `rds`, `elasticache`, `opensearch`, `eks`, `msk`) deshabilitados por compatibilidad con Render Free; todos los servicios livianos en memoria (`s3`, `dynamodb`, `sqs`, `sns`, `secretsmanager`, `kms`, `ssm`, `iam`, `events`, `logs`, `cloudwatch`, `apigateway`, `ses`, `stepfunctions`, etc.) quedan activos sin licencia ni token.
- **Consola Web opcional (`Dockerfile.ui`):** `floci/floci-ui:latest` apuntando mediante `AWS_ENDPOINT_URL` a la URL HTTPS de este servicio.
