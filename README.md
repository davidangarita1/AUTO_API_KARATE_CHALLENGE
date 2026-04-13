# Reto de Automatización de API Karate

Proyecto de automatización de pruebas de API REST utilizando **Karate DSL** y **JUnit 5**, orientado a validar los flujos de autenticación (registro e inicio de sesión) de la API pública [DemoBlaze](https://api.demoblaze.com).

---

## Requisitos previos

- **Java 17** o superior → `java -version`
- **Maven 3.6** o superior → `mvn -version`

---

## Pasos para ejecutar el proyecto

### 1. Clonar el repositorio

```bash
git clone https://github.com/davidangarita1/AUTO_API_KARATE_CHALLENGE
cd AUTO_API_KARATE_CHALLENGE
```

### 2. Ejecutar todas las pruebas

```bash
mvn clean test
```

### 3. Ver el reporte de resultados

Una vez ejecutadas las pruebas, el reporte HTML se genera automáticamente en:

```
target/karate-reports/karate-summary.html
```

Abre ese archivo en tu navegador para ver el detalle de cada escenario.

---

## Escenarios de prueba

### Signup (`features/auth/signup.feature`)

| Tag | Escenario | Descripción |
|---|---|---|
| `@smoke` `@createUser` | Crear un nuevo usuario | Registra un usuario dinámico y valida respuesta exitosa |
| `@regression` | Intentar crear un usuario ya existente | Valida el mensaje de error cuando el usuario ya existe |

### Login (`features/auth/login.feature`)

| Escenario | Descripción |
|---|---|
| Usuario y password correcto en login | Usa el usuario creado en signup para autenticarse y valida el token |
| Usuario y password incorrecto en login | Valida el mensaje de error con credenciales incorrectas |

> **Nota:** El escenario de login importa automáticamente el usuario creado por signup mediante `callonce`, garantizando que el flujo esté integrado de extremo a extremo.

---

## Configuración base

El archivo `karate-config.js` centraliza la configuración del proyecto:

```javascript
baseUrl: 'https://api.demoblaze.com'
```
