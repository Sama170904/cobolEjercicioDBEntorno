-- Eliminar la tabla si ya existe
DROP TABLE IF EXISTS SUCURSALES;

-- Crear la tabla
CREATE TABLE SUCURSALES (
    CODIGO_SUCURSAL VARCHAR(4) PRIMARY KEY,
    NOMBRE_SUCURSAL VARCHAR(40),
    ESTADO CHAR(1) -- A = Activa, I = Inactiva
);

-- Insertar datos de prueba
INSERT INTO SUCURSALES (CODIGO_SUCURSAL, NOMBRE_SUCURSAL, ESTADO) VALUES
('1000', 'MATRIZ PRINCIPAL', 'A'),
('1001', 'SUCURSAL NORTE', 'A'),
('1002', 'SUCURSAL SUR', 'A'),
('9999', 'SUCURSAL CERRADA', 'I'); -- Esta disparará el rechazo por inactiva