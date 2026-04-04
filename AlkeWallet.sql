-- ============================================================
--  ALKE WALLET — Script SQL Completo
--  Motor: MySQL
--  Descripción: Base de datos relacional para gestionar
--  usuarios, monedas y transacciones de la billetera digital ALKE WALLET.

-- ============================================================
-- Este script está hecho por orden lógico de creación de tablas
-- ============================================================

-- ============================================================
-- LECCIÓN 1: CREAR Y SELECCIONAR LA BASE DE DATOS
-- ============================================================

CREATE DATABASE IF NOT EXISTS AlkeWallet;

USE AlkeWallet;

SHOW DATABASES;


-- ============================================================
-- LECCIÓN 4 (DDL): DEFINICIÓN DE TABLAS
-- ============================================================

-- ------------------------------------------------------------
-- TABLA: moneda
-- Debe crearse PRIMERO porque usuario y transacción la referencian
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS moneda (
    currency_id      INT            NOT NULL AUTO_INCREMENT,
    currency_name    VARCHAR(50)    NOT NULL,
    currency_symbol  VARCHAR(10)    NOT NULL,
    CONSTRAINT pk_moneda PRIMARY KEY (currency_id)
);

-- ------------------------------------------------------------
-- TABLA: usuario
-- Referencia a moneda (moneda preferida del usuario)
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS usuario (
    user_id              INT             NOT NULL AUTO_INCREMENT,
    nombre               VARCHAR(100)    NOT NULL,
    correo_electronico   VARCHAR(150)    NOT NULL,
    contrasena           VARCHAR(255)    NOT NULL,
    saldo                INT             NOT NULL DEFAULT 0,
    currency_id          INT             NOT NULL,
    CONSTRAINT pk_usuario    PRIMARY KEY (user_id),
    CONSTRAINT uq_correo     UNIQUE      (correo_electronico),
    CONSTRAINT fk_usr_moneda FOREIGN KEY (currency_id)
        REFERENCES moneda (currency_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- ------------------------------------------------------------
-- TABLA: transaccion
-- Referencia a usuario (emisor y receptor) y a moneda
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS transaccion (
    transaction_id    INT             NOT NULL AUTO_INCREMENT,
    sender_user_id    INT             NOT NULL,
    receiver_user_id  INT             NOT NULL,
    importe           INT             NOT NULL,
    transaction_date  DATETIME        NOT NULL DEFAULT CURRENT_TIMESTAMP,
    currency_id       INT             NOT NULL,
    CONSTRAINT pk_transaccion      PRIMARY KEY (transaction_id),
    CONSTRAINT fk_tx_sender        FOREIGN KEY (sender_user_id)
        REFERENCES usuario (user_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_tx_receiver      FOREIGN KEY (receiver_user_id)
        REFERENCES usuario (user_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_tx_moneda        FOREIGN KEY (currency_id)
        REFERENCES moneda (currency_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- ------------------------------------------------------------
-- ALTER TABLE: Añadir fecha_creacion a usuario
-- ------------------------------------------------------------
ALTER TABLE usuario
    ADD COLUMN fecha_creacion DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP;

-- ------------------------------------------------------------
-- ÍNDICES COMPUESTOS para optimizar búsquedas frecuentes
-- ------------------------------------------------------------
-- Índice para buscar transacciones por emisor y fecha
CREATE INDEX idx_tx_sender_date
    ON transaccion (sender_user_id, transaction_date);

-- Índice para buscar transacciones por receptor y fecha
CREATE INDEX idx_tx_receiver_date
    ON transaccion (receiver_user_id, transaction_date);

-- Índice para buscar usuarios por moneda
CREATE INDEX idx_usr_currency
    ON usuario (currency_id);

-- Verificar estructura de las tablas
SHOW TABLES;
DESCRIBE moneda;
DESCRIBE usuario;
DESCRIBE transaccion;
SHOW CREATE TABLE transaccion;


-- ============================================================
-- LECCIÓN 3 (DML): INSERTAR DATOS DE PRUEBA
-- ============================================================

-- ------------------------------------------------------------
-- INSERT: Monedas
-- ------------------------------------------------------------
INSERT INTO moneda (currency_name, currency_symbol) VALUES
    ('Peso Chileno',    'CLP'),
    ('Dólar Americano', 'USD'),
    ('Euro',            'EUR'),
    ('Peso Argentino',  'ARS'),
    ('Sol Peruano',     'PEN');

-- ------------------------------------------------------------
-- INSERT: Usuarios (incluye credenciales de prueba del sistema)
-- ------------------------------------------------------------
INSERT INTO usuario (nombre, correo_electronico, contrasena, saldo, currency_id) VALUES
    ('Administrador',    'admin@gmail.com',    '1234',              1500000, 1),
    ('María González',   'maria@gmail.com',    'pass_maria',         320000, 1),
    ('Carlos Pérez',     'carlos@gmail.com',   'pass_carlos',        850000, 2),
    ('Ana Rodríguez',    'ana@gmail.com',       'pass_ana',           125000, 3),
    ('Luis Martínez',    'luis@gmail.com',      'pass_luis',         2100000, 1),
    ('Sofía Torres',     'sofia@gmail.com',     'pass_sofia',         430000, 2),
    ('Diego Ramírez',    'diego@gmail.com',     'pass_diego',          75000, 1),
    ('Valentina López',  'valentina@gmail.com', 'pass_valentina',     960000, 3),
    ('Matías Herrera',   'matias@gmail.com',    'pass_matias',        310000, 1),
    ('Camila Fuentes',   'camila@gmail.com',    'pass_camila',       1250000, 2);

-- ------------------------------------------------------------
-- INSERT: Transacciones de prueba iniciales
-- ------------------------------------------------------------
INSERT INTO transaccion (sender_user_id, receiver_user_id, importe, transaction_date, currency_id) VALUES
    (1, 2,  50000,  '2024-01-10 09:15:00', 1),
    (2, 3,  30000,  '2024-01-11 10:30:00', 1),
    (3, 4,    200,  '2024-01-12 11:45:00', 2),
    (4, 5,  15000,  '2024-01-13 14:00:00', 3),
    (5, 1, 100000,  '2024-01-14 16:20:00', 1),
    (6, 7,  25000,  '2024-01-15 08:05:00', 1),
    (7, 8,    150,  '2024-01-16 13:50:00', 2),
    (8, 9,  80000,  '2024-01-17 17:30:00', 3),
    (9, 10, 45000,  '2024-01-18 09:00:00', 1),
    (10, 1, 60000,  '2024-01-19 12:15:00', 2);


-- ============================================================
-- LECCIÓN 3: TAREA PLUS  SCRIPT DE 50 TRANSACCIONES ALEATORIAS
-- Usando Procedimientos con secuencia iterativa
-- ============================================================

DELIMITER $$;

CREATE PROCEDURE IF NOT EXISTS cargar_transacciones_aleatorias()
BEGIN
    DECLARE i INT DEFAULT 1;
    DECLARE v_sender   INT;
    DECLARE v_receiver INT;
    DECLARE v_importe  INT;
    DECLARE v_currency INT;
    DECLARE v_fecha    DATETIME;

    WHILE i <= 50 DO
        -- Emisor aleatorio entre usuarios 1 y 10
        SET v_sender   = FLOOR(1 + RAND() * 10);

        -- Receptor diferente al emisor
        SET v_receiver = FLOOR(1 + RAND() * 10);
        IF v_receiver = v_sender THEN
            SET v_receiver = IF(v_sender < 10, v_sender + 1, v_sender - 1);
        END IF;
        
        -- Importe aleatorio entre 1000 y 500000
        SET v_importe  = ROUND((1000 + RAND() * 499000), 2);

        -- Moneda aleatoria entre 1 y 5
        SET v_currency = FLOOR(1 + RAND() * 5);

        -- Fecha aleatoria dentro del año 2024
        SET v_fecha    = DATE_ADD('2024-01-01 00:00:00',
                            INTERVAL FLOOR(RAND() * 365 * 24 * 60) MINUTE);

        INSERT INTO transaccion
            (sender_user_id, receiver_user_id, importe, transaction_date, currency_id)
        VALUES
            (v_sender, v_receiver, v_importe, v_fecha, v_currency);

        SET i = i + 1;
    END WHILE;
END$$

DELIMITER ;

-- Ejecutar el procedimiento para cargar las 50 transacciones
CALL cargar_transacciones_aleatorias();

-- Verificar cantidad total de transacciones cargadas
SELECT COUNT(*) AS total_transacciones FROM transaccion;


-- ============================================================
-- LECCIÓN 2: CONSULTAS SQL
-- ============================================================

-- ------------------------------------------------------------
-- CONSULTA 1: SELECT básico — todos los usuarios
-- ------------------------------------------------------------
SELECT
    user_id,
    nombre,
    correo_electronico,
    FORMAT(saldo,0) as saldo,
    fecha_creacion
FROM usuario;

-- ------------------------------------------------------------
-- CONSULTA 2: Nombre de la moneda elegida por un usuario específico
-- (usuario con user_id = 1 → Administrador)
-- ------------------------------------------------------------
SELECT
    u.nombre            AS nombre_usuario,
    m.currency_name     AS nombre_moneda,
    m.currency_symbol   AS simbolo_moneda
FROM usuario u
INNER JOIN moneda m ON u.currency_id = m.currency_id
WHERE u.user_id = 1;

-- ------------------------------------------------------------
-- CONSULTA 3: Todas las transacciones registradas
-- ------------------------------------------------------------
SELECT
    t.transaction_id,
    u_sender.nombre     AS emisor,
    u_receiver.nombre   AS receptor,
    FORMAT(t.importe,0) AS importe,
    m.currency_symbol   AS moneda,
    t.transaction_date  AS fecha
FROM transaccion t
INNER JOIN usuario  u_sender   ON t.sender_user_id   = u_sender.user_id
INNER JOIN usuario  u_receiver ON t.receiver_user_id = u_receiver.user_id
INNER JOIN moneda   m          ON t.currency_id      = m.currency_id
ORDER BY t.transaction_date DESC;

-- ------------------------------------------------------------
-- CONSULTA 4: Todas las transacciones de un usuario específico
-- (como emisor O receptor — user_id = 1)
-- ------------------------------------------------------------
SELECT
    t.transaction_id,
    u_sender.nombre     AS emisor,
    u_receiver.nombre   AS receptor,
    FORMAT(t.importe,0) AS importe,
    m.currency_symbol   AS moneda,
    t.transaction_date  AS fecha
FROM transaccion t
INNER JOIN usuario  u_sender   ON t.sender_user_id   = u_sender.user_id
INNER JOIN usuario  u_receiver ON t.receiver_user_id = u_receiver.user_id
INNER JOIN moneda   m          ON t.currency_id      = m.currency_id
WHERE t.sender_user_id   = 1
   OR t.receiver_user_id = 1
ORDER BY t.transaction_date DESC;

-- ------------------------------------------------------------
-- CONSULTA 5: Filtro con WHERE y operadores lógicos
-- Transacciones con importe mayor a 50000 en moneda CLP
-- ------------------------------------------------------------
SELECT
    t.transaction_id,
    u_sender.nombre     AS emisor,
    FORMAT(t.importe,0) AS importe,
    t.transaction_date
FROM transaccion t
INNER JOIN usuario u_sender ON t.sender_user_id = u_sender.user_id
INNER JOIN moneda  m        ON t.currency_id     = m.currency_id
WHERE t.importe > 50000
  AND m.currency_symbol = 'CLP'
ORDER BY t.importe DESC;

-- ------------------------------------------------------------
-- CONSULTA 6: Sub-consulta — total de transacciones por usuario
-- ------------------------------------------------------------
SELECT
    u.user_id,
    u.nombre,
    (
        SELECT COUNT(*)
        FROM transaccion t
        WHERE t.sender_user_id = u.user_id
           OR t.receiver_user_id = u.user_id
    ) AS total_transacciones,
    (
        SELECT COALESCE (FORMAT(SUM(t.importe), 0))
        FROM transaccion t
        WHERE t.sender_user_id = u.user_id
    ) AS total_enviado
FROM usuario u
ORDER BY total_transacciones DESC;

-- ------------------------------------------------------------
-- CONSULTA 7: Agregaciones — COUNT y SUM por usuario emisor
-- ------------------------------------------------------------
SELECT
    u.nombre                        AS usuario,
    COUNT(t.transaction_id)         AS cantidad_transacciones,
    FORMAT(SUM(t.importe),0)        AS monto_total_enviado,
    FORMAT(AVG(t.importe),0)        AS promedio_por_transaccion
FROM transaccion t
INNER JOIN usuario u ON t.sender_user_id = u.user_id
GROUP BY u.user_id, u.nombre
ORDER BY monto_total_enviado DESC;
-- ------------------------------------------------------------
-- TAREA PLUS - VISTA: Top-5 usuarios con mayor saldo
-- ------------------------------------------------------------
CREATE VIEW vista_top5_usuarios AS
SELECT
    user_id,
    nombre,
    correo_electronico,
    FORMAT(saldo,0) as saldo,
    currency_id
FROM usuario
ORDER BY saldo DESC
LIMIT 5;

-- Consultar la vista
SELECT * FROM vista_top5_usuarios;


-- ============================================================
-- LECCIÓN 3 (DML): UPDATE — Modificar correo electrónico
-- ============================================================

-- Sentencia DML para modificar el correo electrónico
-- de un usuario específico (user_id = 2 → María González)
UPDATE usuario
SET correo_electronico = 'maria.gonzalez@gmail.com'
WHERE user_id = 2;

-- Verificar el cambio
SELECT user_id, nombre, correo_electronico
FROM usuario
WHERE user_id = 2;


-- ============================================================
-- LECCIÓN 3 (DML): DELETE — Eliminar una transacción
-- ============================================================

-- Sentencia para eliminar los datos de una transacción completa
-- (eliminado de la fila completa — transaction_id = 1)
DELETE FROM transaccion
WHERE transaction_id = 1;

-- Verificar que fue eliminada
SELECT COUNT(*) AS transacciones_restantes FROM transaccion;


-- ============================================================
-- LECCIÓN 3: TRANSACCIONALIDAD — START TRANSACTION / COMMIT / ROLLBACK
-- ============================================================

-- ------------------------------------------------------------
-- EJEMPLO 1: Transacción exitosa con COMMIT
-- Transferencia de saldo entre dos usuarios
-- ------------------------------------------------------------
START TRANSACTION;

    -- Descontar saldo al emisor (user_id = 3 → Carlos Pérez)
    UPDATE usuario
    SET saldo = saldo - 50000
    WHERE user_id = 3;

    -- Acreditar saldo al receptor (user_id = 4 → Ana Rodríguez)
    UPDATE usuario
    SET saldo = saldo + 50000
    WHERE user_id = 4;

    -- Registrar la transacción
    INSERT INTO transaccion (sender_user_id, receiver_user_id, importe, currency_id)
    VALUES (3, 4, 50000, 1);

COMMIT;

-- Verificar saldos actualizados
SELECT user_id, nombre, saldo FROM usuario WHERE user_id IN (3, 4);

-- ------------------------------------------------------------
-- EJEMPLO 2: Transacción con ROLLBACK
-- Simula un error y revierte todos los cambios
-- ------------------------------------------------------------
START TRANSACTION;

    -- Descontar saldo al emisor (user_id = 5 → Luis Martínez)
    UPDATE usuario
    SET saldo = saldo - 200000
    WHERE user_id = 5;

    -- Acreditar saldo al receptor (user_id = 6 → Sofía Torres)
    UPDATE usuario
    SET saldo = saldo + 200000
    WHERE user_id = 6;

    -- Simulación de error detectado: el importe supera el límite permitido
    -- Se revierte toda la operación
ROLLBACK;

-- Verificar que los saldos NO cambiaron
SELECT user_id, nombre, saldo FROM usuario WHERE user_id IN (5, 6);

-- ------------------------------------------------------------
-- EJEMPLO 3: Simulación de error de integridad referencial + ROLLBACK
-- Intentar insertar una transacción con un usuario inexistente
-- ------------------------------------------------------------
START TRANSACTION;

    -- Esto fallará porque user_id = 999 no existe en la tabla usuario
    -- MySQL lanzará un error de FK constraint violation
    INSERT INTO transaccion (sender_user_id, receiver_user_id, importe, currency_id)
    VALUES (999, 1, 10000, 1);

    -- Si llegara aquí (no llegará), haríamos COMMIT
    COMMIT;

-- Al producirse el error de integridad referencial, se revierte:
ROLLBACK;

-- Verificar que la transacción inválida NO fue registrada
SELECT * FROM transaccion WHERE sender_user_id = 999;


-- ============================================================
-- FIN DEL SCRIPT — AlkeWallet.sql
-- ============================================================
