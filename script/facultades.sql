-- =============================================================================
-- TABLA: FACULTADES
-- Base de datos: Sistema de Gestión Académica / Financiera
-- =============================================================================

DROP TABLE IF EXISTS FACULTADES;

CREATE TABLE FACULTADES (
    CODIGO VARCHAR(5) PRIMARY KEY,
    NOMBRE VARCHAR(40) NOT NULL,
    ESTADO CHAR(1) NOT NULL -- A = Activa, I = Inactiva
);

-- Inserción de datos de prueba
INSERT INTO FACULTADES (CODIGO, NOMBRE, ESTADO) VALUES
('ING01', 'FACULTAD DE INGENIERIA Y CIENCIAS',      'A'),
('MED01', 'FACULTAD DE MEDICINA Y SALUD',          'A'),
('ECO01', 'FACULTAD DE CIENCIAS ECONOMICAS',       'A'),
('DER01', 'FACULTAD DE DERECHO Y CS. POLITICAS',   'A'),
('HUM01', 'FACULTAD DE CIENCIAS HUMANAS Y EDUC.',   'A'),
('ART99', 'FACULTAD DE ARTES EN LIQUIDACION',       'I'); -- Dispara rechazo de facultad inactiva
