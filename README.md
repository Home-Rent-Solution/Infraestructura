# Home Rent Solution · Infraestructura del backend

Cómo levantar todo el backend en un PC: las bases de datos, el orden de arranque y un script que abre todos los servicios.

## Con Docker (sin instalar Java, MySQL ni Node)

Requisitos: [Docker Desktop](https://www.docker.com/products/docker-desktop/), unos 6 GB de RAM libres e internet. Solo hace falta clonar **este** repo: el código de los demás se descarga y compila desde GitHub.

```powershell
git clone https://github.com/Home-Rent-Solution/Infraestructura.git
cd Infraestructura
docker compose up -d --build
```

La primera vez tarda, porque compila los 13 proyectos Java y el frontend. Si el PC se queda sin memoria, conviene compilar de a uno: `docker compose build ms-usuarios`, y así con cada servicio.

| Qué | Dirección |
|---|---|
| Página | http://localhost:5173 |
| API Gateway y Swagger | http://localhost:8090/swagger-ui.html |
| Eureka | http://localhost:8761 |
| RabbitMQ | http://localhost:15672 (usuario y clave `homerent`) |
| MySQL | `127.0.0.1:3308` (usuario `root`, clave `homerent`) |

- **Seguridad:** los puertos se abren solo hacia el propio PC, y los microservicios no se exponen. La única entrada a la API es el Gateway, que valida el JWT y los permisos.
- **Claves:** son de desarrollo. Se cambian con un archivo `.env` que defina `MYSQL_CLAVE` y `RABBITMQ_CLAVE` antes del primer arranque.
- **Detener:** `docker compose stop`. Los datos se conservan. `docker compose down -v` borra también los datos.


## Requisitos

- **Java 25** (JDK).
- **MySQL 8** encendido en el puerto 3306, con el usuario `root` sin contraseña (por ejemplo, el de Laragon).
- Los repos clonados **uno al lado del otro**, en la misma carpeta que este:

```
backend/
├── infraestructura/     ← este repo
├── eureka/
├── apigateway/
├── MS-ANFITRIONES/
├── MS-COMENTARIOS/
├── MS-INQUILINOS/
├── MS-LIMPIEZA/
├── MS-MENSAJERIA/
├── MS-PAGOS/
├── MS-PRECIOS/
├── MS-PROPIEDADES/
├── MS-RESERVAS/
├── MS-SEGUROS/
└── MS-USUARIOS/
```

No hace falta RabbitMQ: MS-Reservas y MS-Pagos funcionan sin él.

## Pasos

1. **Crear las bases de datos** (solo la primera vez): ejecutar `crear_bases.sql` en HeidiSQL (*Archivo → Cargar archivo SQL → Ejecutar*) o en la consola:
   ```
   mysql -u root < crear_bases.sql
   ```
   Tres servicios (Anfitriones, Comentarios y Limpieza) no crean su base solos, así que sin este paso no arrancan.
2. **Levantar todo:** doble clic en `levantar_todo.bat`. Abre una ventana por servicio en este orden:
   1. **Eureka**, y espera 30 segundos.
   2. **Los 11 microservicios**.
   3. **El API Gateway**, al final.
3. Esperar 1 o 2 minutos (la primera vez más, porque cada servicio se compila) y revisar:
   - **Eureka:** http://localhost:8761 → deben aparecer los 11 microservicios y el Gateway.
   - **Swagger:** http://localhost:8090/swagger-ui.html → elegir el servicio en *Select a definition*.

Para detener un servicio, cerrar su ventana o presionar `Ctrl + C` dentro de ella.

## Servicios

| Servicio | Puerto | Base de datos | Ruta en el Gateway |
|---|---|---|---|
| Eureka | 8761 | — | — |
| API Gateway | 8090 | — | punto de entrada |
| MS-Comentarios | 8080 | `db_comentarios_dev` | `/api/v1/comentarios` |
| MS-Propiedades | 8081 | `db_propiedades` | `/api/v1/propiedades` |
| MS-Anfitriones | 8082 | `db_anfitriones_dev` | `/api/v1/anfitriones` |
| MS-Inquilinos | 8083 | `db_inquilinos` | `/api/v1/inquilinos` |
| MS-Reservas | 8084 | `db_reservas` | `/api/v1/reservas` |
| MS-Pagos | 8085 | `db_pagos` | `/api/v1/pagos` |
| MS-Limpieza | 8086 | `db_limpieza` | `/api/v1/limpiezas` |
| MS-Mensajería | 8087 | `db_mensajeria` | `/api/v1/mensajes`, `/api/v1/contacto` |
| MS-Precios | 8088 | `db_precios` | `/api/v1/precios` |
| MS-Seguros | 8089 | `db_seguros` | `/api/v1/seguros` |
| MS-Usuarios | 8091 | `db_usuarios` | `/api/v1/auth`, `/api/v1/usuarios` |

`db_anfitriones_test` la usan solo las pruebas de MS-Anfitriones.

El frontend se conecta siempre al **Gateway (8090)**, que revisa el token JWT y los permisos por rol antes de enviar cada petición al microservicio que corresponde.

## Usuarios de prueba

MS-Usuarios crea un usuario por rol al arrancar (administrador, anfitrión e inquilino). Cuáles son, y dónde están sus contraseñas, se explica en el README de MS-Usuarios.

## Pruebas de integración

Hay dos niveles de pruebas.

### 1. Pruebas automáticas de cada servicio (JUnit)

Se corren con `.\mvnw test` dentro de cada repo. Las de seguridad e integración son:

| Repo | Pruebas | Qué revisan |
|---|---|---|
| `apigateway` | `FiltroJwtTest` | La tabla de permisos por rol, tokens alterados, vencidos o de renovación, y que las cabeceras del usuario salgan del token |
| `MS-USUARIOS` | `AuthIntegracionTest` (MockMvc) | Registro, login, `/me`, respuestas 401 y 403, renovación del token y creación del perfil en MS-Inquilinos |
| `MS-RESERVAS` | `ReservaControllerTest`, `ReservaServiceTest` | Que un inquilino solo vea y cree reservas a su nombre |
| `MS-MENSAJERIA` | `ContactoControllerTest` (MockMvc) | El formulario de contacto y sus validaciones |

### 2. Colección de Postman (todo el backend junto)

`postman/HomeRentSolution.postman_collection.json` recorre el sistema completo **a través del Gateway**, con 25 peticiones en 5 carpetas: autenticación, propiedades y precios, reservas, usuarios y contacto. Cada petición revisa su resultado, por ejemplo:

- el login guarda los tokens que usan las peticiones siguientes;
- un inquilino que reserva enviando otro `idInquilino` queda igual a su nombre;
- un inquilino que pide una reserva ajena recibe 403.

Para correrla:

1. Levantar el backend completo con los **datos de ejemplo** (si se usó antes, ejecutar `reiniciar_datos.sql` y volver a arrancar).
2. En Postman: *Import* → elegir el archivo → clic derecho sobre la colección → *Run collection* → *Run*. O con Postman CLI:
   ```
   postman collection run postman/HomeRentSolution.postman_collection.json
   ```
   El Gateway se toma de la variable `baseUrl` (`http://localhost:8090`).

Resultado esperado: 25 peticiones y 40 verificaciones, sin fallas.

## Volver a los datos de ejemplo

`reiniciar_datos.sql` borra todas las bases y las crea vacías. Al volver a arrancar, cada servicio carga sus datos de ejemplo.

> ⚠️ Borra todo lo creado (cuentas registradas, reservas, pagos, mensajes) y no se puede deshacer. Ejecutarlo con los servicios detenidos.

## Problemas comunes

- **"Access denied for user 'root'"**: hay otro MySQL ocupando el puerto 3306 (por ejemplo, el servicio de Windows `MySQL80`). Detenerlo y encender el de Laragon.
- **"Unknown database"**: falta ejecutar `crear_bases.sql`.
- **"Port … was already in use"**: ese servicio ya está corriendo en otra ventana.
- **Un servicio no aparece en Eureka**: esperar 30 segundos más; el registro no es inmediato.
