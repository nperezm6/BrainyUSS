# SonarCloud Setup - AcadUSS

## 🎯 Objetivos de Calidad
- **Bugs**: 0 (según SonarCloud)
- **Code Smells**: 0 (según SonarCloud)
- **Vulnerabilidades**: ≤1 (según SonarCloud)
- **Cobertura**: ≥90% (ya alcanzado)

## 🔧 Configuración

### 1. Crear Proyectos en SonarCloud
1. Ir a [SonarCloud](https://sonarcloud.io)
2. Crear organización: `nperezm6`
3. Crear proyectos:
   - `acaduss-backend`
   - `acaduss-frontend`
   - `acaduss-infrastructure`

### 2. Configurar Variables en Azure DevOps
Crear Variable Group `Sonar_Variables`:

```
SONAR_TOKEN=<token_de_sonarcloud>
SONAR_ORGANIZATION=nperezm6
SONAR_PROJECT_KEY=acaduss-backend
SONAR_PROJECT_KEY_FRONTEND=acaduss-frontend
SONAR_PROJECT_KEY_INFRASTRUCTURE=acaduss-infrastructure
```

### 3. Obtener Token de SonarCloud
1. Ir a SonarCloud → Account → Security
2. Generar token con permisos:
   - Execute Analysis
   - Create Projects
   - Administer Projects

## 📊 Análisis de Calidad

### Backend
- **Proyecto**: `acaduss-backend`
- **Organización**: `nperezm6`
- **Fuentes**: `src/`
- **Tests**: `test/`
- **Cobertura**: LCOV reports

### Frontend
- **Proyecto**: `acaduss-frontend`
- **Organización**: `nperezm6`
- **Fuentes**: `src/`
- **Tests**: `src/` (Vitest)
- **Cobertura**: LCOV reports

### Infraestructura
- **Proyecto**: `acaduss-infrastructure`
- **Organización**: `nperezm6`
- **Fuentes**: `.`
- **Configuración**: Docker, scripts

## 🔍 Métricas de Calidad

### Criterios de Aceptación
- **Bugs**: 0
- **Code Smells**: 0
- **Vulnerabilidades**: ≤1
- **Cobertura**: ≥90%
- **Duplicación**: <3%
- **Mantenibilidad**: A

### Reglas de Calidad
- **TypeScript**: ESLint rules
- **JavaScript**: ESLint rules
- **Security**: OWASP Top 10
- **Performance**: Best practices
- **Maintainability**: Code complexity

## 🚀 Ejecución

### Local
```bash
# Analizar calidad
./scripts/analyze-quality.sh

# Corregir problemas
./scripts/fix-quality-issues.sh

# Ejecutar SonarCloud local
npx sonar-scanner
```

### Pipeline
Los pipelines de Azure DevOps ejecutan automáticamente:
1. **Lint**: ESLint analysis
2. **Test**: Unit tests with coverage
3. **SonarCloud**: Quality analysis
4. **Quality Gate**: Pass/Fail based on criteria

## 📈 Reportes

### SonarCloud Dashboard
- **URL Backend**: https://sonarcloud.io/project/overview?id=acaduss-backend
- **URL Frontend**: https://sonarcloud.io/project/overview?id=acaduss-frontend
- **URL Infrastructure**: https://sonarcloud.io/project/overview?id=acaduss-infrastructure

### Métricas Disponibles
- **Bugs**: Errores de programación
- **Vulnerabilities**: Problemas de seguridad
- **Code Smells**: Problemas de mantenibilidad
- **Coverage**: Cobertura de pruebas
- **Duplications**: Código duplicado
- **Technical Debt**: Deuda técnica

## 🛠️ Troubleshooting

### Problemas Comunes

#### Pipeline Falla
1. Verificar variables de SonarCloud
2. Verificar token de autenticación
3. Revisar logs de pipeline

#### Quality Gate Falla
1. Revisar métricas en SonarCloud
2. Corregir bugs y code smells
3. Mejorar cobertura de pruebas

#### Cobertura Baja
1. Agregar más tests unitarios
2. Verificar configuración de LCOV
3. Revisar exclusiones en sonar-project.properties

## 📚 Referencias
- [SonarCloud Documentation](https://docs.sonarcloud.io/)
- [Azure DevOps SonarCloud Extension](https://marketplace.visualstudio.com/items?itemName=SonarSource.sonarcloud)
- [ESLint Rules](https://eslint.org/docs/rules/)
- [TypeScript Best Practices](https://typescript-eslint.io/rules/)


