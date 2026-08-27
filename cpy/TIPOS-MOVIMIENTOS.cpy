
       01 DC-TIPOS-MOVIMIENTO.
          05 TM-CODIGO-TIPO-MOV     PIC X(3).
          05 TM-DESCRIPCION         PIC X(30).
          05 TM-CUENTA-DEBITO       PIC S9(10).
          05 TM-CUENTA-CREDITO      PIC S9(10).
          05 TM-ESTADO              PIC X(1).
             88 TM-ACTIVO        VALUE 'A'.
             88 TM-INACTIVO      VALUE 'I'.

             