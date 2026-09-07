-- =====================================================================
-- SCRIPT DE CREACION Y CARGA DE TABLAS: CUADRE CONTABLE
-- =====================================================================

DROP TABLE IF EXISTS TABLA_PARAMETRIZACIONES CASCADE;
CREATE TABLE TABLA_PARAMETRIZACIONES (
    COD_MOTIVO          VARCHAR(2)  NOT NULL,
    TIPO_ENTRADA        VARCHAR(15) NOT NULL,
    CUENTA_CONTABLE     VARCHAR(12) NOT NULL,
    ID_CUENTA           VARCHAR(4)  NOT NULL,
    NOMBRE_CUENTA       VARCHAR(30) NOT NULL,
    OFICINA_AFECTACION  VARCHAR(3)  NOT NULL,
    PRIMARY KEY (COD_MOTIVO, TIPO_ENTRADA)
);

DROP TABLE IF EXISTS TABLA_MOVIMIENTOS CASCADE;
CREATE TABLE TABLA_MOVIMIENTOS (
    ID_MOV              SERIAL PRIMARY KEY,
    FECHA_MOV           VARCHAR(10)   NOT NULL,
    HORA_MOV            VARCHAR(8)    NOT NULL,
    COD_CLIENTE         VARCHAR(6)    NOT NULL,
    COD_MOTIVO          VARCHAR(2)    NOT NULL,
    VALOR               NUMERIC(13,2) NOT NULL,
    OFICINA             VARCHAR(3)    NOT NULL,
    CUENTA_CLIENTE      VARCHAR(10)   NOT NULL,
    DOCUMENTO           VARCHAR(6)    NOT NULL
);

-- =====================================================================
-- INSERCION DE PARAMETRIZACIONES SEGUN PDF
-- =====================================================================
INSERT INTO TABLA_PARAMETRIZACIONES 
(COD_MOTIVO, TIPO_ENTRADA, CUENTA_CONTABLE, ID_CUENTA, NOMBRE_CUENTA, OFICINA_AFECTACION)
VALUES
('01', 'PARTIDA',        '110100100001', '1001', 'CAJA',               '001'),
('01', 'CONTRAPARTIDA',  '210200200001', '2001', 'DEPOSITOS CLIENTES',  '001'),
('02', 'PARTIDA',        '110100100002', '1002', 'CAJA',               '002'),
('02', 'CONTRAPARTIDA',  '410300300001', '3001', 'INGRESOS SERVICIOS',  '002');

-- =====================================================================
-- INSERCION DE MOVIMIENTOS SEGUN PDF (VALIDOS Y CASOS DE ERROR)
-- =====================================================================
INSERT INTO TABLA_MOVIMIENTOS 
(FECHA_MOV, HORA_MOV, COD_CLIENTE, COD_MOTIVO, VALOR, OFICINA, CUENTA_CLIENTE, DOCUMENTO)
VALUES
-- Movimientos de la Oficina 001 (Suman 1500.00 exactos para cuadre de ejemplo del PDF)
('03/09/2026', '08:15:10', '100001', '01', 150.00,  '001', '1234567890', '000001'),
('03/09/2026', '08:20:35', '100025', '01', 250.00,  '001', '1234567891', '000002'),
('03/09/2026', '08:45:00', '100030', '01', 500.00,  '001', '1234567893', '000004'),
('03/09/2026', '09:00:15', '100045', '01', 600.00,  '001', '1234567894', '000005'),

-- Movimientos de la Oficina 002 (Suman 800.00 exactos para cuadre de ejemplo del PDF)
('03/09/2026', '09:10:12', '100087', '02', 100.00,  '002', '1234567892', '000003'),
('03/09/2026', '09:30:22', '100092', '02', 300.00,  '002', '1234567895', '000006'),
('03/09/2026', '10:05:40', '100098', '02', 400.00,  '002', '1234567896', '000007'),

-- Casos de Rechazo / Error para verificar listado de errores
('03/09/2026', '10:15:00', '100110', '01', 0.00,    '001', '1234567897', '000008'), -- Valor en cero
('03/09/2026', '10:20:00', '100115', '99', 120.00,  '001', '1234567898', '000009'), -- Motivo no parametrizado
('03/09/2026', '10:25:00', '100120', '01', 80.00,   '   ', '1234567899', '000010'); -- Oficina invalida
