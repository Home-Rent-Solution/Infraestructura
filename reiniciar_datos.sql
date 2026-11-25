-- =====================================================================
-- Home Rent Solution: vuelve todas las bases a los datos de ejemplo
-- =====================================================================
-- ATENCION: borra TODO lo que se haya creado (cuentas registradas, reservas,
-- pagos, mensajes...). No se puede deshacer.
--
-- Usarlo con los microservicios DETENIDOS. Al volver a arrancarlos, cada uno
-- crea sus tablas otra vez y carga sus datos de ejemplo.

DROP DATABASE IF EXISTS db_anfitriones_dev;
DROP DATABASE IF EXISTS db_anfitriones_test;
DROP DATABASE IF EXISTS db_comentarios_dev;
DROP DATABASE IF EXISTS db_inquilinos;
DROP DATABASE IF EXISTS db_limpieza;
DROP DATABASE IF EXISTS db_mensajeria;
DROP DATABASE IF EXISTS db_pagos;
DROP DATABASE IF EXISTS db_precios;
DROP DATABASE IF EXISTS db_propiedades;
DROP DATABASE IF EXISTS db_reservas;
DROP DATABASE IF EXISTS db_seguros;
DROP DATABASE IF EXISTS db_usuarios;

-- se vuelven a crear vacías (lo mismo que crear_bases.sql)
CREATE DATABASE db_anfitriones_dev  CHARACTER SET utf8mb4;
CREATE DATABASE db_anfitriones_test CHARACTER SET utf8mb4;
CREATE DATABASE db_comentarios_dev  CHARACTER SET utf8mb4;
CREATE DATABASE db_inquilinos       CHARACTER SET utf8mb4;
CREATE DATABASE db_limpieza         CHARACTER SET utf8mb4;
CREATE DATABASE db_mensajeria       CHARACTER SET utf8mb4;
CREATE DATABASE db_pagos            CHARACTER SET utf8mb4;
CREATE DATABASE db_precios          CHARACTER SET utf8mb4;
CREATE DATABASE db_propiedades      CHARACTER SET utf8mb4;
CREATE DATABASE db_reservas         CHARACTER SET utf8mb4;
CREATE DATABASE db_seguros          CHARACTER SET utf8mb4;
CREATE DATABASE db_usuarios         CHARACTER SET utf8mb4;

SHOW DATABASES LIKE 'db\_%';
