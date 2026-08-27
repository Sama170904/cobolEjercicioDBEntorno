
       01 DC-PLAN-CUENTAS.
          05 PC-CUENTA-CONTABLE     PIC S9(10).
          05 PC-DESCRIPCION         PIC X(50).
          05 PC-TIPO-CUENTA         PIC X(1).
             88 PC-ACTIVO        VALUE 'A'.
             88 PC-PASIVO        VALUE 'P'.
             88 PC-INGRESO       VALUE 'I'.
             88 PC-GASTO         VALUE 'G'.
          05 PC-ESTADO              PIC X(1).
             88 PC-ACTIVA        VALUE 'A'.
             88 PC-INACTIVA      VALUE 'I'.

             