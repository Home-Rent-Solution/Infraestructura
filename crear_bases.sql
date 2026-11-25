-- =====================================================================
-- Home Rent Solution: crea las bases de datos de todos los microservicios
-- =====================================================================
-- Se puede ejecutar las veces que se quiera: si una base ya existe, no la toca.
-- Uso: en HeidiSQL, Archivo > Cargar archivo SQL... > Ejecutar (F9),
-- o en la consola: mysql -u root < crear_bases.sql
--
-- Las tablas no se crean aquí: cada microservicio las crea al arrancar
-- (ddl-auto: update) y carga sus datos de ejemplo si están vacías.

CREATE DATABASE IF NOT EXISTS db_anfitriones_dev  CHARACTER SET utf8mb4;  -- MS-Anfitriones (perfil dev)
CREATE DATABASE IF NOT EXISTS db_anfitriones_test CHARACTER SET utf8mb4;  -- pruebas de MS-Anfitriones
CREATE DATABASE IF NOT EXISTS db_comentarios_dev  CHARACTER SET utf8mb4;  -- MS-Comentarios (perfil dev)
CREATE DATABASE IF NOT EXISTS db_inquilinos       CHARACTER SET utf8mb4;  -- MS-Inquilinos
CREATE DATABASE IF NOT EXISTS db_limpieza         CHARACTER SET utf8mb4;  -- MS-Limpieza
CREATE DATABASE IF NOT EXISTS db_mensajeria       CHARACTER SET utf8mb4;  -- MS-Mensajeria
CREATE DATABASE IF NOT EXISTS db_pagos            CHARACTER SET utf8mb4;  -- MS-Pagos
CREATE DATABASE IF NOT EXISTS db_precios          CHARACTER SET utf8mb4;  -- MS-Precios
CREATE DATABASE IF NOT EXISTS db_propiedades      CHARACTER SET utf8mb4;  -- MS-Propiedades
CREATE DATABASE IF NOT EXISTS db_reservas         CHARACTER SET utf8mb4;  -- MS-Reservas
CREATE DATABASE IF NOT EXISTS db_seguros          CHARACTER SET utf8mb4;  -- MS-Seguros
CREATE DATABASE IF NOT EXISTS db_usuarios         CHARACTER SET utf8mb4;  -- MS-Usuarios

SHOW DATABASES LIKE 'db\_%';
