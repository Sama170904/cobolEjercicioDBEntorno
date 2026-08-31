-- =============================================================================
-- SCRIPT CONSOLIDADO DE CREACIÓN DE BASE DE DATOS
-- Sistema de Consolidación y Cobros Académicos
-- =============================================================================

\i facultades.sql
\i estudiantes.sql
\i conceptoscobro.sql

SELECT 'FACULTADES CREADAS: ' || COUNT(*) FROM FACULTADES;
SELECT 'ESTUDIANTES CREADOS: ' || COUNT(*) FROM ESTUDIANTES;
SELECT 'CONCEPTOS CREADOS: ' || COUNT(*) FROM CONCEPTOS_COBRO;
