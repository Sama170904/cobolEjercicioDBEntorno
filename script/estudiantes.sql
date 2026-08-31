-- =============================================================================
-- TABLA: ESTUDIANTES
-- Base de datos: Sistema de Gestión Académica / Financiera
-- =============================================================================

DROP TABLE IF EXISTS ESTUDIANTES;

CREATE TABLE ESTUDIANTES (
    CODIGO_ESTUDIANTE NUMERIC(10) PRIMARY KEY,
    NOMBRE VARCHAR(40) NOT NULL,
    FACULTAD VARCHAR(5) NOT NULL,
    ESTADO CHAR(1) NOT NULL, -- A = Activo, S = Suspendido, R = Retirado
    FECHA_INGRESO NUMERIC(8) NOT NULL, -- Formato AAAAMMDD
    VALOR_MATRICULA NUMERIC(9,2) NOT NULL
);

-- Inserción de datos de prueba para validaciones del proceso batch
-- Fecha de proceso de prueba: 20260605
INSERT INTO ESTUDIANTES (CODIGO_ESTUDIANTE, NOMBRE, FACULTAD, ESTADO, FECHA_INGRESO, VALOR_MATRICULA) VALUES
-- Estudiantes Válidos (Activos, > 180 días antigüedad, Facultad activa)
(1000000001, 'CARLOS ANDRES MENDOZA RIOS',        'ING01', 'A', 20250115, 1200000.00),
(1000000002, 'VALENTINA SOFIA GOMEZ CASTRO',       'MED01', 'A', 20240810, 2500000.00),
(1000000003, 'SANTIAGO ALEJANDRO RAMIREZ MORA',    'ECO01', 'A', 20250201, 1500000.00),
(1000000004, 'MARIANA LUCIA HERRERA PAEZ',         'DER01', 'A', 20230720, 1800000.00),
(1000000005, 'JUAN PABLO VELEZ JARAMILLO',         'HUM01', 'A', 20240110, 1100000.00),

-- Estudiante Suspendido (Para probar rechazo: ESTUDIANTE NO ACTIVO)
(1000000006, 'ANDREA PAOLA DUQUE ROJAS',           'ING01', 'S', 20240115, 1200000.00),

-- Estudiante Retirado (Para probar rechazo: ESTUDIANTE NO ACTIVO)
(1000000007, 'CAMILO ESTEBAN ORTIZ SILVA',         'ECO01', 'R', 20230201, 1400000.00),

-- Estudiante Nuevo con < 180 días de antigüedad (Para probar rechazo: ANTIGÜEDAD INSUFICIENTE)
-- Ingresó el 20260401 (65 días a 20260605)
(1000000008, 'GABRIEL EDUARDO LOPEZ MARIN',        'ING01', 'A', 20260401, 1300000.00),

-- Estudiante con Facultad Inactiva (Para probar rechazo: FACULTAD INACTIVA O INEXISTENTE)
(1000000009, 'LAURA CRISTINA RIVERA SALAZAR',      'ART99', 'A', 20240810, 1600000.00),

-- Estudiante con Matrícula Baja (Para probar rechazo: VALOR SUPERA LÍMITE PERMITIDO)
(1000000010, 'DIEGO FERNANDO TORRES VARGAS',       'DER01', 'A', 20240115,  300000.00);
