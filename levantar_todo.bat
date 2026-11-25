@echo off
title Home Rent Solution - levantar backend
REM ================================================================
REM  Levanta todo el backend de Home Rent Solution.
REM  Cada servicio se abre en su propia ventana. Para detenerlo,
REM  cierra su ventana o presiona Ctrl+C dentro de ella.
REM
REM  Requisitos: Java 25, MySQL encendido (root sin contrasena) y las
REM  bases creadas con crear_bases.sql. Los repos tienen que estar uno
REM  al lado del otro, en la misma carpeta que "infraestructura".
REM ================================================================

REM la carpeta que contiene todos los repos (la de arriba de esta)
cd /d "%~dp0.."

echo.
echo [1/3] Eureka (puerto 8761)
start "Eureka 8761" /d "%cd%\eureka" cmd /k mvnw.cmd spring-boot:run
echo       Esperando 30 segundos a que Eureka arranque...
timeout /t 30 /nobreak > nul

echo.
echo [2/3] Microservicios
start "MS-Propiedades 8081" /d "%cd%\MS-PROPIEDADES" cmd /k mvnw.cmd spring-boot:run
timeout /t 3 /nobreak > nul
start "MS-Anfitriones 8082" /d "%cd%\MS-ANFITRIONES" cmd /k mvnw.cmd spring-boot:run
timeout /t 3 /nobreak > nul
start "MS-Inquilinos 8083" /d "%cd%\MS-INQUILINOS" cmd /k mvnw.cmd spring-boot:run
timeout /t 3 /nobreak > nul
start "MS-Reservas 8084" /d "%cd%\MS-RESERVAS" cmd /k mvnw.cmd spring-boot:run
timeout /t 3 /nobreak > nul
start "MS-Pagos 8085" /d "%cd%\MS-PAGOS" cmd /k mvnw.cmd spring-boot:run
timeout /t 3 /nobreak > nul
start "MS-Limpieza 8086" /d "%cd%\MS-LIMPIEZA" cmd /k mvnw.cmd spring-boot:run
timeout /t 3 /nobreak > nul
start "MS-Mensajeria 8087" /d "%cd%\MS-MENSAJERIA" cmd /k mvnw.cmd spring-boot:run
timeout /t 3 /nobreak > nul
start "MS-Precios 8088" /d "%cd%\MS-PRECIOS" cmd /k mvnw.cmd spring-boot:run
timeout /t 3 /nobreak > nul
start "MS-Seguros 8089" /d "%cd%\MS-SEGUROS" cmd /k mvnw.cmd spring-boot:run
timeout /t 3 /nobreak > nul
start "MS-Comentarios 8080" /d "%cd%\MS-COMENTARIOS" cmd /k mvnw.cmd spring-boot:run
timeout /t 3 /nobreak > nul
start "MS-Usuarios 8091" /d "%cd%\MS-USUARIOS" cmd /k mvnw.cmd spring-boot:run
echo       Esperando 30 segundos antes de abrir el Gateway...
timeout /t 30 /nobreak > nul

echo.
echo [3/3] API Gateway (puerto 8090)
start "API Gateway 8090" /d "%cd%\apigateway\apigateway" cmd /k mvnw.cmd spring-boot:run

echo.
echo Listo. Los servicios tardan 1 o 2 minutos en terminar de arrancar
echo (la primera vez mas, porque compilan). Despues revisa:
echo   Eureka:   http://localhost:8761
echo   Swagger:  http://localhost:8090/swagger-ui.html
echo.
pause
