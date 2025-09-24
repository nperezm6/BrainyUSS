# Configuración de Gemini API para Asistente Académico

Este documento explica cómo configurar la API de Google Gemini para el asistente académico del Portal USS.

## ¿Qué es Gemini?

Google Gemini es un modelo de inteligencia artificial desarrollado por Google que se especializa en tareas de comprensión y generación de texto. En nuestro caso, lo hemos configurado como un asistente académico especializado en ayudar a estudiantes universitarios.

## Obtener la API Key de Gemini

### Paso 1: Crear una cuenta en Google AI Studio

1. Ve a [Google AI Studio](https://aistudio.google.com/)
2. Inicia sesión con tu cuenta de Google
3. Si es la primera vez, acepta los términos y condiciones

### Paso 2: Generar una API Key

1. En el dashboard de Google AI Studio, busca la sección "Get API Key"
2. Haz clic en "Create API Key"
3. Selecciona "Create API key in new project" o elige un proyecto existente
4. Copia la API key generada (formato: `AIza...`)

### Paso 3: Configurar la API Key en el proyecto

1. Copia el archivo de ejemplo de variables de entorno:
   ```bash
   cd infra
   copy env.example .env
   ```

2. Edita el archivo `.env` y reemplaza `your_gemini_api_key_here` con tu API key real:
   ```env
   GEMINI_API_KEY=AIzaSyC...tu_api_key_aqui
   ```

3. Si estás ejecutando el backend directamente, también puedes exportar la variable de entorno:
   ```bash
   # Windows
   set GEMINI_API_KEY=AIzaSyC...tu_api_key_aqui
   
   # Linux/Mac
   export GEMINI_API_KEY=AIzaSyC...tu_api_key_aqui
   ```

## Características del Asistente Académico

El asistente está configurado con las siguientes características:

### Especialización Académica
- **Enfoque**: Ayuda con asignaturas universitarias
- **Idioma**: Responde siempre en español
- **Tono**: Profesional pero amigable, como un tutor académico

### Capacidades
1. **Explicaciones didácticas**: Proporciona explicaciones claras de conceptos académicos
2. **Resolución de problemas**: Ayuda con ejercicios y problemas de estudio
3. **Métodos de estudio**: Sugiere técnicas de aprendizaje efectivas
4. **Soporte multidisciplinario**: Puede ayudar con cualquier materia universitaria
5. **Recomendaciones de documentos**: Sugiere apuntes relacionados con la consulta

### Configuración Técnica
- **Modelo**: Gemini 1.5 Flash (última versión)
- **Temperatura**: 0.7 (balance entre creatividad y precisión)
- **Tokens máximos**: 1024 por respuesta
- **Contexto**: Incluye documentos relacionados del sistema

## Verificación de la Configuración

### Probar el Asistente

1. Inicia el backend:
   ```bash
   cd backend
   npm run start
   ```

2. Prueba el endpoint del chat:
   ```bash
   curl -X POST http://localhost:3000/api/chat/query \
     -H "Content-Type: application/json" \
     -d '{"text": "Explícame qué es la programación orientada a objetos"}'
   ```

3. En el frontend, abre la aplicación y prueba el chat sidebar

### Ejemplos de Consultas

El asistente puede responder preguntas como:
- "¿Cómo se resuelve una integral por partes?"
- "Explícame el concepto de herencia en programación"
- "¿Cuáles son las mejores técnicas para estudiar matemáticas?"
- "Ayúdame a entender la fotosíntesis"
- "¿Cómo puedo mejorar mi comprensión lectora?"

## Solución de Problemas

### Error: "Gemini API key not configured"
- Verifica que la variable `GEMINI_API_KEY` esté configurada
- Asegúrate de que el archivo `.env` esté en la ubicación correcta
- Reinicia el servidor después de cambiar las variables de entorno

### Error: "Gemini API error: 403"
- Verifica que tu API key sea válida
- Asegúrate de que la API key tenga permisos para usar Gemini
- Verifica que no hayas excedido los límites de uso

### Error: "Gemini API error: 429"
- Has excedido el límite de requests por minuto
- Espera unos minutos antes de hacer más consultas
- Considera implementar rate limiting en tu aplicación

## Límites y Consideraciones

### Límites de la API
- **Requests por minuto**: Varía según tu plan
- **Tokens por request**: Máximo 1024 tokens de respuesta
- **Costo**: Consulta los precios actuales en Google AI Studio

### Mejores Prácticas
1. **Preguntas específicas**: El asistente funciona mejor con consultas específicas
2. **Contexto académico**: Menciona la materia o tema cuando sea relevante
3. **Seguimiento**: Puedes hacer preguntas de seguimiento para profundizar en un tema
4. **Documentos relacionados**: El sistema automáticamente sugiere apuntes relacionados

## Monitoreo y Logs

El sistema registra errores de la API en los logs del backend. Para monitorear el uso:

1. Revisa los logs del servidor para errores de API
2. Monitorea el uso de tokens en Google AI Studio
3. Verifica que las respuestas sean apropiadas para el contexto académico

## Actualizaciones Futuras

El sistema está diseñado para ser fácilmente actualizable:
- Cambio de modelo: Solo modifica el nombre del modelo en `chatbot.service.ts`
- Ajuste de parámetros: Modifica `generationConfig` según necesidades
- Nuevas capacidades: Extiende el `systemPrompt` para nuevas funcionalidades

---

**Nota**: Mantén tu API key segura y no la compartas públicamente. Si sospechas que ha sido comprometida, genera una nueva en Google AI Studio.
