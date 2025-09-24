@echo off
echo 🔒 Ejecutando análisis de seguridad local...

REM Verificar que Docker esté ejecutándose
docker --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Error: Docker no está instalado o no está ejecutándose
    exit /b 1
)

REM Verificar que el backend esté ejecutándose
curl -f http://localhost:3000/api/health >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Error: Backend no está ejecutándose en localhost:3000
    echo 💡 Ejecuta: cd backend && npm run start
    exit /b 1
)

echo ✅ Backend detectado en localhost:3000

REM Crear directorio de reportes
if not exist "reports\security" mkdir "reports\security"

echo 🔍 Ejecutando OWASP ZAP Security Scan...

docker run --rm ^
    --name zap-security-scan ^
    -v "%cd%\reports\security:/zap/wrk/:rw" ^
    -t owasp/zap2docker-stable ^
    zap-baseline.py ^
    -t http://host.docker.internal:3000 ^
    -J zap-report.json ^
    -r zap-report.html ^
    -x zap-report.xml ^
    -s zap-report.md ^
    --hook=/zap/auth_hook.py ^
    --progress ^
    --timeout=300

if %errorlevel% equ 0 (
    echo ✅ Análisis de seguridad completado exitosamente
    echo 📊 Reportes generados en: reports\security\
    echo 📄 Abrir reporte HTML: reports\security\zap-report.html
) else (
    echo ❌ Error en el análisis de seguridad
    exit /b 1
)

echo 🎉 Análisis completado
