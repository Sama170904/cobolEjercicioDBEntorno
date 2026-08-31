      * COPYBOOK ESTUDIANTES
       01 DC-ESTUDIANTES.
          05 EST-CODIGO-ESTUDIANTE      PIC 9(10).
          05 EST-NOMBRE                 PIC X(40).
          05 EST-FACULTAD               PIC X(5).
          05 EST-ESTADO                 PIC X(1).
             88 EST-ACTIVO              VALUE 'A'.
             88 EST-SUSPENDIDO          VALUE 'S'.
             88 EST-RETIRADO            VALUE 'R'.
          05 EST-FECHA-INGRESO          PIC 9(8).
          05 EST-VALOR-MATRICULA        PIC 9(7)V99.
