      * COPYBOOK CONCEPTOS-COBRO
       01 DC-CONCEPTOS-COBRO.
          05 CON-CODIGO-CONCEPTO        PIC X(4).
          05 CON-DESCRIPCION            PIC X(30).
          05 CON-CENTRO-COSTO           PIC 9(8).
          05 CON-TIPO-COBRO             PIC X(1).
             88 CON-FIJO                VALUE 'F'.
             88 CON-VARIABLE            VALUE 'V'.
          05 CON-ESTADO                 PIC X(1).
             88 CON-ACTIVO              VALUE 'A'.
             88 CON-INACTIVO            VALUE 'I'.

      * TABLA EN MEMORIA (50 POSICIONES)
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
