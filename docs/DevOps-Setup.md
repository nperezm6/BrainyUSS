# Configuración DevOps/QA - AcadUSS

## Prerrequisitos

### 1. Azure DevOps
- Crear organización en Azure DevOps
- Configurar repositorios:
  - `AcadUSS_back` (Backend)
  - `AcadUSS_front` (Frontend)

### 2. SonarCloud
- Crear cuenta en [SonarCloud](https://sonarcloud.io)
- Crear organización: `nperezm6`
- Crear proyectos:
  - `acaduss-backend`
  - `acaduss-frontend`

### 3. Variables de Pipeline
Crear Variable Groups en Azure DevOps:

#### Sonar_Variables
- `SONAR_TOKEN`: Token de autenticación de SonarCloud
- `SONAR_ORGANIZATION`: `nperezm6`
- `SONAR_PROJECT_KEY`: `acaduss-backend`
- `SONAR_PROJECT_KEY_FRONTEND`: `acaduss-frontend`

## Configuración de Pipelines

### Backend Pipeline
1. Ir a Azure DevOps → Pipelines → New Pipeline
2. Seleccionar repositorio: `AcadUSS_back`
3. Usar archivo: `azure-pipelines.yml`
4. Configurar variables del grupo `Sonar_Variables`

### Frontend Pipeline
1. Ir a Azure DevOps → Pipelines → New Pipeline
2. Seleccionar repositorio: `AcadUSS_front`
3. Usar archivo: `azure-pipelines.yml`
4. Configurar variables del grupo `Sonar_Variables`

## Configuración de SonarCloud

### 1. Backend
```properties
sonar.projectKey=acaduss-backend
sonar.organization=nperezm6
sonar.projectName=AcadUSS Backend
```

### 2. Frontend
```properties
sonar.projectKey=acaduss-frontend
sonar.organization=nperezm6
sonar.projectName=AcadUSS Frontend
```

## Ejecución Local

### Instalar dependencias
```bash
# Backend
cd backend
npm install

# Frontend
cd front
npm install
```

### Ejecutar pruebas
```bash
# Backend
cd backend
npm run test:coverage

# Frontend
cd front
npm run test:coverage
```

### Ejecutar análisis completo
```bash
./scripts/run-qa-analysis.sh
```

## Criterios de Calidad

### Obligatorios
- **Cobertura**: ≥90%
- **Bugs**: 0 (SonarCloud)
- **Code Smells**: 0 (SonarCloud)
- **Vulnerabilidades**: ≤1 (SonarCloud + OWASP ZAP)

### Lighthouse
- **Performance**: ≥80
- **Accessibility**: ≥80
- **Best Practices**: ≥80
- **SEO**: ≥80

## Reportes

### Ubicaciones
- **Cobertura Backend**: `backend/coverage/lcov-report/index.html`
- **Cobertura Frontend**: `front/coverage/lcov-report/index.html`
- **Lighthouse**: `reports/lighthouse-report.html`
- **OWASP ZAP**: `reports/owasp-zap/`

### Azure DevOps
- **Pipeline Runs**: Azure DevOps → Pipelines
- **Test Results**: Azure DevOps → Test Plans
- **Code Coverage**: Azure DevOps → Code Coverage

### SonarCloud
- **Backend**: https://sonarcloud.io/project/overview?id=acaduss-backend
- **Frontend**: https://sonarcloud.io/project/overview?id=acaduss-frontend

## Troubleshooting

### Pipeline Falla
1. Verificar variables de SonarCloud
2. Verificar permisos de repositorio
3. Revisar logs de pipeline

### SonarCloud No Conecta
1. Verificar token de autenticación
2. Verificar organización y proyecto
3. Verificar configuración de pipeline

### Pruebas Fallan
1. Verificar cobertura mínima (90%)
2. Corregir bugs y code smells
3. Actualizar dependencias

## Contacto
- **Desarrollador**: nperezm6
- **Repositorio**: Azure DevOps
- **Documentación**: `/docs/Quality-Assurance-Plan.md`





