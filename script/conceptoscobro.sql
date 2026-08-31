-- =============================================================================
-- TABLA: CONCEPTOS_COBRO
-- Base de datos: Sistema de Gestión Académica / Financiera
-- =============================================================================

DROP TABLE IF EXISTS CONCEPTOS_COBRO;

CREATE TABLE CONCEPTOS_COBRO (
    CODIGO_CONCEPTO VARCHAR(4) PRIMARY KEY,
    DESCRIPCION VARCHAR(30) NOT NULL,
    CENTRO_COSTO NUMERIC(8) NOT NULL,
    TIPO_COBRO CHAR(1) NOT NULL, -- F = Fijo, V = Variable
    ESTADO CHAR(1) NOT NULL -- A = Activo, I = Inactivo
);

-- Inserción de conceptos parametrizados (ordenados para carga en memoria)
INSERT INTO CONCEPTOS_COBRO (CODIGO_CONCEPTO, DESCRIPCION, CENTRO_COSTO, TIPO_COBRO, ESTADO) VALUES
('BIB1', 'REPOSICION MATERIAL BIBLIOTECA', 10010001, 'F', 'A'),
('CAR1', 'CARNETIZACION Y DUPLICADO',     10010002, 'F', 'A'),
('CER1', 'CERTIFICADO DE ESTUDIOS',       10010003, 'F', 'A'),
('CER2', 'CERTIFICADO DE NOTAS OFICIAL',  10010003, 'F', 'A'),
('DEP1', 'DERECHO DE GRADO ORDINARIO',    10020001, 'F', 'A'),
('EXA1', 'EXAMEN DE REPOSICION EXT.',     10030001, 'F', 'A'),
('EXA2', 'EXAMEN DE VALIDACION',          10030001, 'F', 'A'),
('LAB1', 'USO LABORATORIO ESPECIALIZADO', 10040001, 'V', 'A'),
('LAB2', 'REACTIVOS Y MATERIALES LAB',    10040002, 'V', 'A'),
('MAT1', 'MATRICULA CURSO ADICIONAL',     10050001, 'V', 'A'),
('MAT2', 'MATRICULA CURSO VACACIONAL',    10050001, 'V', 'A'),
('SEG1', 'SEGURO MEDICO ESTUDIANTIL',     10060001, 'F', 'A'),
('OBS1', 'CONCEPTO DESCONTINUADO',        10090001, 'F', 'I'), -- Inactivo (Prueba rechazo)
('OLD2', 'PROGRAMA ANTERIOR EXTINTO',     10090002, 'V', 'I'); -- Inactivo (Prueba rechazo)
