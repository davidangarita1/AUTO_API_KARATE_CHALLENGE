# Conclusiones y Hallazgos — AUTO_API_KARATE_CHALLENGE

**Proyecto:** Automatización de pruebas API - DemoBlaze Auth  
**Fecha:** 13 de abril de 2026 | **API:** `https://api.demoblaze.com`

---

## Resultados de ejecución

### Signup — Registro de usuario

![Reporte Signup](docs/images/report-signup.png)

| Escenario                              | Estado  |
| -------------------------------------- | ------- |
| Crear un nuevo usuario                 | Exitoso |
| Intentar crear un usuario ya existente | Exitoso |

### Login — Inicio de sesión

![Reporte Login](docs/images/report-login.png)

| Escenario                              | Estado  |
| -------------------------------------- | ------- |
| Usuario y password correcto en login   | Exitoso |
| Usuario y password incorrecto en login | Exitoso |

**Total: 4 escenarios — 4 exitosos — 0 fallidos**

---

## Hallazgos

| ID   | Hallazgo                                                           | Severidad |
| ---- | ------------------------------------------------------------------ | --------- |
| H-01 | La API siempre retorna `HTTP 200`, incluso en errores de negocio   | Alta      |
| H-02 | La contraseña viaja codificada en Base64 (reversible, no seguro)   | Alta      |
| H-03 | No se valida la fortaleza de la contraseña al registrarse          | Media     |
| H-04 | Un username vacío genera `HTTP 500` en lugar de `400`              | Media     |
| H-05 | El registro exitoso retorna un string vacío `""`, sin confirmación | Baja      |

### H-01 — Códigos HTTP incorrectos

La API responde `200 OK` aunque la operación falle. Lo esperado sería `409` para usuario duplicado, `401` para credenciales incorrectas y `400` para parámetros faltantes. Esto obliga a los consumidores a inspeccionar siempre el cuerpo de la respuesta para detectar errores.

### H-02 — Contraseña en Base64

Base64 no es cifrado: cualquier persona que intercepte el tráfico puede decodificarlo en segundos. Representa un riesgo de seguridad crítico (OWASP A02: Cryptographic Failures).

### H-03 — Sin política de contraseñas

El sistema permite contraseñas de un carácter, lo que facilita ataques de fuerza bruta sobre las cuentas de los usuarios.

### H-04 — Username vacío provoca error de servidor

El servidor no valida la entrada y lanza un error interno (`500`), evidenciando ausencia de controles en la capa de ingreso de datos.

### H-05 — Respuesta exitosa ambigua

Al registrarse con éxito, la API retorna `""`. Los integradores no tienen un indicador claro de éxito más allá de la ausencia de `errorMessage`.

---

## Conclusión general

La API de DemoBlaze cumple con los flujos básicos de autenticación, pero presenta desviaciones importantes en el diseño REST y en la seguridad que la harían inaceptable en un entorno productivo real. Las pruebas automatizadas con Karate DSL permitieron detectar estos problemas de forma sistemática, reproducible y documentada, demostrando el valor de la automatización como herramienta de calidad continua.
