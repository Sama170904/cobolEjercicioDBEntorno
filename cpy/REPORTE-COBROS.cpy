      * COPYBOOK REPORTE-COBROS
       01 REP-CAB-TITULO.
          05 FILLER                     PIC X(35) VALUE SPACES.
          05 FILLER                     PIC X(50) VALUE
             "UNIVERSIDAD INTERNACIONAL - CONTROL DE COBROS".
          05 FILLER                     PIC X(35) VALUE SPACES.

       01 REP-CAB-FECHAS.
          05 FILLER                     PIC X(22) VALUE
             "FECHA DE EJECUCION  : ".
          05 REP-GEN-FECHA              PIC X(10).
          05 FILLER                     PIC X(5)  VALUE "  ".
          05 REP-GEN-HORA               PIC X(8).
          05 FILLER                     PIC X(20) VALUE SPACES.
          05 FILLER                     PIC X(24) VALUE
             "FECHA PROCESO ACADEMICO: ".
          05 REP-PROC-FECHA             PIC X(10).

       01 REP-SEPARADOR-DOBLE.
          05 FILLER                     PIC X(120) VALUE ALL "=".

       01 REP-SEPARADOR-SIMPLE.
          05 FILLER                     PIC X(120) VALUE ALL "-".

      * SECCION 1: COBROS EXITOSOS
       01 REP-TITULO-SECCION-1.
          05 FILLER                     PIC X(45) VALUE
             ">>> SECCION 1: COBROS GENERADOS EXITOSAMENTE".

       01 REP-COL-EXITOSOS.
          05 FILLER PIC X(10) VALUE "F. COBRO  ".
          05 FILLER PIC X(12) VALUE "COD. ESTUD  ".
          05 FILLER PIC X(7)  VALUE "FAC.   ".
          05 FILLER PIC X(6)  VALUE "CONC  ".
          05 FILLER PIC X(10) VALUE "C. COSTO  ".
          05 FILLER PIC X(6)  VALUE "TIPO  ".
          05 FILLER PIC X(15) VALUE "VALOR CARGO    ".
          05 FILLER PIC X(32) VALUE "IDENTIFICADOR UNICO           ".

       01 REP-DETALLE-EXITOSO.
          05 REP-EXIT-FECHA             PIC 9(8).
          05 FILLER                     PIC X(2)  VALUE SPACES.
          05 REP-EXIT-ESTUDIANTE        PIC 9(10).
          05 FILLER                     PIC X(2)  VALUE SPACES.
          05 REP-EXIT-FACULTAD          PIC X(5).
          05 FILLER                     PIC X(2)  VALUE SPACES.
          05 REP-EXIT-CONCEPTO          PIC X(4).
          05 FILLER                     PIC X(2)  VALUE SPACES.
          05 REP-EXIT-C-COSTO           PIC 9(8).
          05 FILLER                     PIC X(3)  VALUE SPACES.
          05 REP-EXIT-TIPO              PIC X(1).
          05 FILLER                     PIC X(3)  VALUE SPACES.
          05 REP-EXIT-VALOR             PIC ZZZ,ZZ9.99.
          05 FILLER                     PIC X(3)  VALUE SPACES.
          05 REP-EXIT-ID                PIC X(30).

      * SECCION 2: RECHAZOS
       01 REP-TITULO-SECCION-2.
          05 FILLER                     PIC X(45) VALUE
             ">>> SECCION 2: REGISTROS DE CARGOS RECHAZADOS".

       01 REP-COL-RECHAZADOS.
          05 FILLER PIC X(12) VALUE "ID MOV      ".
          05 FILLER PIC X(10) VALUE "F. CARGO  ".
          05 FILLER PIC X(12) VALUE "COD. ESTUD  ".
          05 FILLER PIC X(6)  VALUE "CONC  ".
          05 FILLER PIC X(15) VALUE "VALOR CARGO    ".
          05 FILLER PIC X(40) VALUE "MOTIVO DEL RECHAZO".

       01 REP-DETALLE-RECHAZO.
          05 REP-RECH-ID-MOV            PIC 9(10).
          05 FILLER                     PIC X(2)  VALUE SPACES.
          05 REP-RECH-FECHA             PIC 9(8).
          05 FILLER                     PIC X(2)  VALUE SPACES.
          05 REP-RECH-ESTUDIANTE        PIC 9(10).
          05 FILLER                     PIC X(2)  VALUE SPACES.
          05 REP-RECH-CONCEPTO          PIC X(4).
          05 FILLER                     PIC X(2)  VALUE SPACES.
          05 REP-RECH-VALOR             PIC ZZZ,ZZ9.99.
          05 FILLER                     PIC X(3)  VALUE SPACES.
          05 REP-RECH-MOTIVO            PIC X(35).

      * SECCION 3: RESUMEN
       01 REP-TITULO-SECCION-3.
          05 FILLER                     PIC X(45) VALUE
             ">>> SECCION 3: RESUMEN Y ESTADISTICAS DEL PROCESO".

       01 REP-LINEA-TOTAL-NUM.
          05 REP-TOT-DESC               PIC X(45).
          05 FILLER                     PIC X(3)  VALUE " : ".
          05 REP-TOT-CANT               PIC ZZZ,ZZ9.

       01 REP-LINEA-TOTAL-MON.
          05 REP-MON-DESC               PIC X(45).
          05 FILLER                     PIC X(3)  VALUE " : ".
          05 REP-MON-VALOR              PIC $$,$$$,$$9.99.
