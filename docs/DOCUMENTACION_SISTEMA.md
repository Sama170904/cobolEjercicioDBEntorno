# SISTEMA DE CONSOLIDACIÓN Y COBROS ACADÉMICOS BATCH

## 1. DESCRIPCIÓN DEL PROCESO

El sistema procesa diariamente los cargos académicos provenientes de dos fuentes independientes:
1. **Plataforma Académica** (`CARGOS_ACADEMICO.TXT`)
2. **Sistema de Servicios Estudiantiles** (`CARGOS_SERVICIOS.TXT`)

Cada noche, el proceso batch consolida los movimientos en un único archivo de trabajo (`MOVIMIENTOS_CONSOLIDADOS.DAT`), valida cada registro contra las tablas de la base de datos (`ESTUDIANTES`, `FACULTADES`, `CONCEPTOS_COBRO`) y contra una estructura en memoria (tabla interna de 50 entradas con búsqueda binaria), generando:
- El archivo oficial para el sistema financiero: `COBROS_GENERADOS.DAT` (75 bytes por registro).
- El reporte de control académico: `REPORTE_COBROS.TXT` con cobros exitosos, registros rechazados y resumen estadístico.

---

## 2. ESTRUCTURA DEL PROYECTO

```text
cobolEjercicioDBEntorno/
├── cbl/                          # Programas fuentes COBOL
│   ├── CARGOSBATCH.sqb          # Fuente con SQL Embebido (GixSQL / PostgreSQL)
│   └── CARGOSBATCH.cbl          # Fuente COBOL estándar (GnuCOBOL)
├── cpy/                          # Copybooks de datos y layouts
│   ├── ESTUDIANTES.cpy          # Estructura de tabla ESTUDIANTES
│   ├── FACULTADES.cpy           # Estructura de tabla FACULTADES
│   ├── CONCEPTOS-COBRO.cpy      # Estructura tabla CONCEPTOS_COBRO y tabla en memoria (50 pos)
│   ├── REG-CARGO.cpy            # Estructura de entrada de cargos (41 bytes)
│   ├── REG-COBRO-SALIDA.cpy     # Estructura de salida oficial (75 bytes)
│   └── REPORTE-COBROS.cpy       # Formatos de cabecera, detalle y resumen del reporte
├── script/                       # Scripts SQL de base de datos
│   ├── estudiantes.sql          # DDL e inserts de prueba de ESTUDIANTES
│   ├── facultades.sql           # DDL e inserts de prueba de FACULTADES
│   ├── conceptoscobro.sql       # DDL e inserts de CONCEPTOS_COBRO
│   └── crear_todo_db.sql        # Script consolidado para ejecutar todos los scripts
├── docs/                         # Archivos de datos, salidas y documentación
│   ├── CARGOS_ACADEMICO.TXT     # Archivo de entrada: Plataforma Académica
│   ├── CARGOS_SERVICIOS.TXT     # Archivo de entrada: Servicios Estudiantiles
│   ├── MOVIMIENTOS_CONSOLIDADOS.DAT # Archivo de trabajo ordenado
│   ├── COBROS_GENERADOS.DAT     # Archivo de cobros exitosos (salida oficial)
│   ├── REPORTE_COBROS.TXT       # Reporte de control con 2 secciones y resumen
│   └── DOCUMENTACION_SISTEMA.md # Este documento
└── jcl/                          # Scripts de compilación y ejecución
    ├── CARGOSBATCH-compile.sh   # Compilación con gixpp y cobc
    └── CARGOSBATCH-run.sh       # Ejecución del binario
```

---

## 3. ESPECIFICACIÓN DE ARCHIVOS Y REGISTROS

### 3.1. Archivos de Entrada (`CARGOS_ACADEMICO.TXT` y `CARGOS_SERVICIOS.TXT`)
- **Organización:** Line Sequential
- **Longitud:** 41 bytes

| Posición | Campo | Tipo COBOL | Longitud | Descripción |
|---|---|---|---|---|
| 1 - 8 | `FECHA-CARGO` | PIC 9(8) | 8 | Fecha del cargo (AAAAMMDD) |
| 9 - 18 | `ID-MOVIMIENTO` | PIC 9(10) | 10 | Identificador único del movimiento |
| 19 - 28 | `CODIGO-ESTUDIANTE` | PIC 9(10) | 10 | Código del estudiante |
| 29 - 32 | `CODIGO-CONCEPTO` | PIC X(4) | 4 | Código del concepto de cobro |
| 33 - 41 | `VALOR` | PIC 9(7)V99 | 9 | Valor monetario del cargo |

### 3.2. Archivo de Salida Oficial (`COBROS_GENERADOS.DAT`)
- **Organización:** Line Sequential
- **Longitud:** 75 bytes

| Posición | Campo | Tipo COBOL | Longitud | Origen / Fuente |
|---|---|---|---|---|
| 1 - 8 | `SAL-FECHA-COBRO` | PIC 9(8) | 8 | Fecha de procesamiento ingresada |
| 9 - 18 | `SAL-CODIGO-ESTUDIANTE` | PIC 9(10) | 10 | Del movimiento de entrada |
| 19 - 23 | `SAL-CODIGO-FACULTAD` | PIC X(5) | 5 | De la tabla `ESTUDIANTES` |
| 24 - 27 | `SAL-CODIGO-CONCEPTO` | PIC X(4) | 4 | Del movimiento de entrada |
| 28 - 35 | `SAL-CENTRO-COSTO` | PIC 9(8) | 8 | De la tabla en memoria de conceptos |
| 36 | `SAL-TIPO-COBRO` | PIC X(1) | 1 | De la tabla en memoria (F/V) |
| 37 - 45 | `SAL-VALOR` | PIC 9(7)V99 | 9 | Del movimiento de entrada |
| 46 - 75 | `SAL-IDENTIFICADOR` | PIC X(30) | 30 | Construido: `COB-AAAAMMDD-EEEEEEEE-MMMMMMMM` |

---

## 4. BASE DE DATOS Y ESTRUCTURA EN MEMORIA

### 4.1. Tablas en Base de Datos

1. **`ESTUDIANTES`**
   - `CODIGO_ESTUDIANTE` (NUMERIC 10, PK)
   - `NOMBRE` (VARCHAR 40)
   - `FACULTAD` (VARCHAR 5)
   - `ESTADO` (CHAR 1: 'A'=Activo, 'S'=Suspendido, 'R'=Retirado)
   - `FECHA_INGRESO` (NUMERIC 8: AAAAMMDD)
   - `VALOR_MATRICULA` (NUMERIC 9,2)

2. **`FACULTADES`**
   - `CODIGO` (VARCHAR 5, PK)
   - `NOMBRE` (VARCHAR 40)
   - `ESTADO` (CHAR 1: 'A'=Activa, 'I'=Inactiva)

3. **`CONCEPTOS_COBRO`**
   - `CODIGO_CONCEPTO` (VARCHAR 4, PK)
   - `DESCRIPCION` (VARCHAR 30)
   - `CENTRO_COSTO` (NUMERIC 8)
   - `TIPO_COBRO` (CHAR 1: 'F'=Fijo, 'V'=Variable)
   - `ESTADO` (CHAR 1: 'A'=Activo, 'I'=Inactivo)

### 4.2. Estructura en Memoria (Tabla de 50 elementos)
Cargada al inicio del programa mediante cursor SQL ordenado por `CODIGO_CONCEPTO`:
```cobol
       01 WS-TABLA-CONCEPTOS-MEM.
          05 WS-TOTAL-CONCEPTOS-MEM     PIC 9(2) VALUE ZEROS.
          05 WS-ENTRADA-CONCEPTO        OCCURS 50 TIMES
             ASCENDING KEY IS TBL-COD-CONCEPTO
             INDEXED BY IDX-CONC.
             10 TBL-COD-CONCEPTO        PIC X(4).
             10 TBL-DESC-CONCEPTO       PIC X(30).
             10 TBL-CENTRO-COSTO        PIC 9(8).
             10 TBL-TIPO-COBRO          PIC X(1).
             10 TBL-ESTADO-CONCEPTO     PIC X(1).
```
- Búsqueda eficiente mediante sentencia `SEARCH ALL WS-ENTRADA-CONCEPTO` (búsqueda binaria O(log N)).

---

## 5. CONSOLIDACIÓN Y ORDENAMIENTO (SORT)

El programa ejecuta un `SORT` interno combinando ambos archivos de entrada mediante un `INPUT PROCEDURE`:
```cobol
           SORT ARCH-SORT
                ON ASCENDING KEY SRT-COD-ESTUDIANTE
                   ASCENDING KEY SRT-COD-CONCEPTO
                   ASCENDING KEY SRT-FECHA-CARGO
                INPUT PROCEDURE IS 3100-LEER-ENTRADAS
                GIVING ARCH-CONSOLIDADO.
```
El archivo resultante `MOVIMIENTOS_CONSOLIDADOS.DAT` es la entrada única sobre la cual se ejecutan las validaciones registro a registro.

---

## 6. MATRIZ DE REGLAS DE VALIDACIÓN

Cada registro se evalúa secuencialmente con las siguientes 9 reglas:

| N° | Validación | Condición de Rechazo | Motivo de Rechazo Generado |
|---|---|---|---|
| 1 | Fecha de Cargo | `FECHA-CARGO <> FECHA-PROCESO` | `FECHA NO CORRESPONDE AL PROCESO` |
| 2 | Existencia de Estudiante | No encontrado en tabla `ESTUDIANTES` | `ESTUDIANTE NO ENCONTRADO` |
| 3 | Estado del Estudiante | `ESTADO <> 'A'` (es 'S' o 'R') | `ESTUDIANTE NO ACTIVO` |
| 4 | Antigüedad del Estudiante | `FECHA-PROCESO - FECHA_INGRESO < 180 días` | `ANTIGUEDAD INSUFICIENTE` |
| 5 | Facultad del Estudiante | No existe en `FACULTADES` o `ESTADO <> 'A'` | `FACULTAD INACTIVA O INEXISTENTE` |
| 6 | Existencia de Concepto | No encontrado en tabla de memoria | `CONCEPTO NO ENCONTRADO` |
| 7 | Estado del Concepto | `TBL-ESTADO-CONCEPTO <> 'A'` (es 'I') | `CONCEPTO INACTIVO` |
| 8 | Valor del Cargo | `VALOR <= 0` | `VALOR INVALIDO` |
| 9 | Límite Máximo del Cargo | `VALOR > (VALOR_MATRICULA * 0.50)` | `VALOR SUPERA LIMITE PERMITIDO` |

---

## 7. CASOS DE PRUEBA INCLUIDOS

El set de datos de prueba en `docs/` cubre 16 movimientos (8 de Plataforma Académica y 8 de Servicios Estudiantiles):

- **6 Cobros Exitosos Generados:**
  - `1000000001` con `CER1` ($450.00)
  - `1000000001` con `MAT1` ($3,500.00) *(Mismo estudiante, fecha y distinto cargo)*
  - `1000000002` con `LAB1` ($5,000.00)
  - `1000000003` con `EXA1` ($1,200.00)
  - `1000000004` con `BIB1` ($350.00)
  - `1000000005` con `SEG1` ($1,500.00)

- **10 Casos de Rechazo que activan cada una de las 9 reglas:**
  - Regla 1: Movimiento con fecha `20260604` vs proceso `20260605`.
  - Regla 2: Estudiante ficticio `9999999999`.
  - Regla 3: Estudiante `1000000006` suspendido ('S') y `1000000007` retirado ('R').
  - Regla 4: Estudiante `1000000008` con 65 días de ingreso.
  - Regla 5: Estudiante `1000000009` con facultad `ART99` inactiva.
  - Regla 6: Concepto desconocido `XXXX`.
  - Regla 7: Concepto inactivo `OBS1`.
  - Regla 8: Cargo con valor en $0.00.
  - Regla 9: Cargo de $200,000.00 superando el 50% de la matrícula ($150,000.00).

---

## 8. COMPILACIÓN Y EJECUCIÓN

### En entorno Linux / Docker (con GixSQL y PostgreSQL):
```bash
# 1. Cargar tablas y datos en PostgreSQL
cd script
psql -h host.docker.internal -p 5434 -U postgres -d postgres -f crear_todo_db.sql

# 2. Compilar
cd ../jcl
./CARGOSBATCH-compile.sh

# 3. Ejecutar
./CARGOSBATCH-run.sh
```

### En entorno GnuCOBOL local:
```bash
cobc -x cbl/CARGOSBATCH.cbl -I cpy/ -o bin/CARGOSBATCH
./bin/CARGOSBATCH
```
