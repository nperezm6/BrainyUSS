# Plan de Aseguramiento de Calidad (IEEE 730-2014)
## AcadUSS - Portal Académico

### 1. Scope (Alcance)
Este plan define los procesos de aseguramiento de calidad para el desarrollo del portal académico AcadUSS, incluyendo tanto el backend (NestJS) como el frontend (React + Vite).

### 2. Purpose (Propósito)
Establecer un marco de trabajo para garantizar la calidad del software, cumplir con los estándares de desarrollo y asegurar la entrega de un producto confiable y mantenible.

### 3. Field (Campo de Aplicación)
- **Backend**: API REST desarrollada en NestJS con TypeScript
- **Frontend**: Aplicación web desarrollada en React con TypeScript
- **Infraestructura**: Docker Compose, PostgreSQL, scripts de automatización
- **Base de datos**: PostgreSQL
- **DevOps**: Azure DevOps, SonarCloud

### 4. Limitations (Limitaciones)
- Cobertura de pruebas limitada a componentes críticos
- Análisis de seguridad enfocado en vulnerabilidades comunes
- Pruebas de rendimiento limitadas a entornos de desarrollo

### 5. Conformance (Conformidad)
Este plan cumple con:
- IEEE 730-2014 (Standard for Software Quality Assurance Processes)
- ISO/IEC 25010 (Software Quality Model)
- OWASP Top 10 (Security Guidelines)

### 6. Usage (Uso)
El plan debe ser seguido por todo el equipo de desarrollo y será revisado en cada iteración del proyecto.

### 7. Organization (Organización)
- **Responsable SQA**: Desarrollador Principal
- **Equipo de Desarrollo**: 1 desarrollador
- **Revisión**: Semanal

## 4. Conceptos Clave SQA

### 4.1 Gestión de Configuración
- **Control de versiones**: Git con Azure DevOps
- **Ramas**: main (producción), develop (desarrollo)
- **Tags**: Versionado semántico (v1.0.0)

### 4.2 Gestión de Cambios
- **Pull Requests**: Revisión obligatoria
- **Code Review**: Revisión de código por pares
- **Testing**: Pruebas obligatorias antes de merge

### 4.3 Trazabilidad
- **Requerimientos**: Documentados en GitHub Issues
- **Pruebas**: Vinculadas a requerimientos específicos
- **Defectos**: Seguimiento en Azure DevOps

### 4.4 Métricas de Calidad
- **Cobertura de código**: ≥90%
- **Bugs**: 0 (según SonarCloud)
- **Code Smells**: 0 (según SonarCloud)
- **Vulnerabilidades**: ≤1 (según SonarCloud + OWASP ZAP)

## 5. Proceso SQA

### 5.1 Implementación

#### 5.1.1 Actividades de Desarrollo
| Actividad | Responsable | Criterios de Aceptación | Artefactos |
|-----------|-------------|-------------------------|------------|
| Desarrollo de código | Desarrollador | Código compila sin errores | Código fuente |
| Pruebas unitarias | Desarrollador | Cobertura ≥90% | Reportes de cobertura |
| Revisión de código | Desarrollador | Sin code smells | Pull Request |
| Integración | Pipeline | Todas las pruebas pasan | Build artifacts |
| Infraestructura | Desarrollador | Docker Compose válido | Configuración |
| Seguridad | Pipeline | Sin vulnerabilidades críticas | Reportes de seguridad |

#### 5.1.2 Actividades de Testing
| Tipo de Prueba | Herramienta | Criterios | Frecuencia |
|-----------------|--------------|-----------|------------|
| Unitarias | Jest/Vitest | Cobertura ≥90% | Cada commit |
| Integración | Manual | Funcionalidad completa | Cada release |
| Infraestructura | Docker Compose | Servicios funcionando | Cada commit |
| Base de datos | PostgreSQL | Conectividad y operaciones | Cada commit |
| Seguridad | OWASP ZAP + Trivy | Vulnerabilidades ≤1 | Semanal |
| Performance | Lighthouse | Score ≥80 | Cada release |

### 5.2 Product Assurance

#### 5.2.1 Criterios de Calidad
- **Funcionalidad**: Todas las funcionalidades implementadas
- **Rendimiento**: Tiempo de respuesta <2s
- **Usabilidad**: Interfaz intuitiva y responsive
- **Seguridad**: Sin vulnerabilidades críticas

#### 5.2.2 Métricas de Producto
- **Líneas de código**: Backend ~2000, Frontend ~3000
- **Complejidad ciclomática**: <10 por función
- **Duplicación**: <5%
- **Mantenibilidad**: A+ (SonarCloud)

### 5.3 Process Assurance

#### 5.3.1 Actividades de Proceso
1. **Planificación**: Definición de tareas y estimaciones
2. **Desarrollo**: Implementación siguiendo estándares
3. **Testing**: Ejecución de pruebas automatizadas
4. **Revisión**: Code review y análisis estático
5. **Despliegue**: Pipeline automatizado

#### 5.3.2 Métricas de Proceso
- **Velocidad**: Story points por sprint
- **Calidad**: Defectos por KLOC
- **Productividad**: Líneas de código por día
- **Eficiencia**: Tiempo de resolución de bugs

## 6. Herramientas y Tecnologías

### 6.1 Desarrollo
- **Backend**: NestJS, TypeScript, PostgreSQL
- **Frontend**: React, TypeScript, Vite, Tailwind CSS
- **Testing**: Jest, Vitest, Testing Library

### 6.2 CI/CD
- **Pipeline**: Azure DevOps
- **Análisis estático**: SonarCloud
- **Seguridad**: OWASP ZAP
- **Performance**: Lighthouse

### 6.3 Monitoreo
- **Calidad**: SonarCloud Quality Gate
- **Seguridad**: OWASP ZAP reports
- **Performance**: Lighthouse reports
- **Cobertura**: Coverage reports

## 7. Plan de Mejoras

### 7.1 Mejoras Prioritarias
1. **Alta**: Implementar pruebas E2E
2. **Media**: Optimizar performance del frontend
3. **Baja**: Mejorar documentación de API

### 7.2 Cronograma
- **Semana 1**: Implementación de pipeline
- **Semana 2**: Configuración de SonarCloud
- **Semana 3**: Análisis de seguridad
- **Semana 4**: Optimización y documentación

## 8. Referencias
- IEEE 730-2014: Standard for Software Quality Assurance Processes
- ISO/IEC 25010: Systems and software Quality Requirements and Evaluation
- OWASP Top 10: Most Critical Web Application Security Risks
- Microsoft Azure DevOps Documentation
- SonarCloud Documentation
