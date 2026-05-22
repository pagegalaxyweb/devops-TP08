#!/bin/bash

docker-compose up -d --build

echo "Esperando a que los servicios inicien..."
sleep 15

echo "=== VERIFICANDO ENDPOINTS ==="

echo -n "Frontend (Nginx) en puerto 80: "
curl -s -o /dev/null -w "%{http_code}\n" http://localhost/

echo -n "Backend API en puerto 80/api/notes: "
curl -s -o /dev/null -w "%{http_code}\n" http://localhost/api/notes

echo -n "Backend Metrics en puerto 80/api/notes (vía metrics): "
curl -s -o /dev/null -w "%{http_code}\n" http://localhost/metrics

echo -n "Prometheus UI en puerto 80/prometheus/: "
curl -s -o /dev/null -w "%{http_code}\n" http://localhost/prometheus/

echo -n "Grafana UI en puerto 80/grafana/: "
curl -s -o /dev/null -w "%{http_code}\n" http://localhost/grafana/

echo "=== ESTADO DE LOS CONTENEDORES ==="
docker-compose ps
