#!/bin/bash

# Script para ejecutar análisis completo de QA
echo "=== AcadUSS QA Analysis Script ==="

# Crear directorio de reportes
mkdir -p reports

# 1. Backend Analysis
echo "1. Analizando Backend..."
cd backend
npm install
npm run lint
npm run test:coverage
npm run build
cd ..

# 2. Frontend Analysis
echo "2. Analizando Frontend..."
cd front
npm install
npm run lint
npm run test:coverage
npm run build
cd ..

# 3. Security Analysis
echo "3. Ejecutando análisis de seguridad..."
# OWASP ZAP scan (requiere Docker)
if command -v docker &> /dev/null; then
    echo "Ejecutando OWASP ZAP scan..."
    ./scripts/owasp-zap-scan.sh
else
    echo "Docker no encontrado. Saltando OWASP ZAP scan."
fi

# 4. Performance Analysis
echo "4. Ejecutando análisis de performance..."
cd front
if command -v lighthouse &> /dev/null; then
    echo "Ejecutando Lighthouse..."
    lighthouse http://localhost:3000 --output=html --output-path=../reports/lighthouse-report.html
else
    echo "Lighthouse no encontrado. Instalando..."
    npm install -g lighthouse
    lighthouse http://localhost:3000 --output=html --output-path=../reports/lighthouse-report.html
fi
cd ..

echo "=== Análisis QA completado ==="
echo "Reportes generados en:"
echo "- Backend coverage: backend/coverage/lcov-report/index.html"
echo "- Frontend coverage: front/coverage/lcov-report/index.html"
echo "- Lighthouse: reports/lighthouse-report.html"
echo "- OWASP ZAP: reports/owasp-zap/"





