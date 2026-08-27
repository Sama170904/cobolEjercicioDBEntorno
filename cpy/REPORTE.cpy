       01 REP-CABECERA-1.
          05 FILLER              PIC X(25) VALUE "FECHA DE GENERACION:".
          05 REP-GEN-FECHA       PIC X(10).
       
       01 REP-CABECERA-2.
          05 FILLER              PIC X(25) VALUE "FECHA CONTABLE    : ".
          05 REP-CONT-FECHA      PIC X(10).

       01 REP-SEPARADOR.
          05 FILLER              PIC X(85) VALUE ALL "-".

       01 REP-TITULOS-COL.
          05 FILLER PIC X(10) VALUE "FECHA     ".
          05 FILLER PIC X(11) VALUE "MOVIMIENTO ".
          05 FILLER PIC X(13) VALUE "CTA CONTABLE ".
          05 FILLER PIC X(5)  VALUE "TIPO ".
          05 FILLER PIC X(13) VALUE "VALOR        ".
          05 FILLER PIC X(20) VALUE "REFERENCIA".

       01 REP-DETALLE.
          05 REP-DET-FECHA       PIC 9(8).
          05 FILLER              PIC X(2)  VALUE SPACES.
          05 REP-DET-MOV         PIC 9(10).
          05 FILLER              PIC X(1)  VALUE SPACES.
          05 REP-DET-CTA         PIC 9(10).
          05 FILLER              PIC X(3)  VALUE SPACES.
          05 REP-DET-TIPO        PIC X(1).
          05 FILLER              PIC X(1)  VALUE SPACES.
          05 REP-DET-VALOR       PIC ZZZ,ZZ9.99.
          05 FILLER              PIC X(4)  VALUE SPACES.
          05 REP-DET-REF         PIC X(20).

       01 REP-TITULO-RESUMEN.
          05 FILLER PIC X(32) VALUE SPACES.
          05 FILLER PIC X(19) VALUE "RESUMEN DEL PROCESO".
       
       01 REP-LINEA-TOTAL.
          05 REP-TOT-DESC        PIC X(36).
          05 FILLER              PIC X(3)  VALUE " : ".
          05 REP-TOT-CANT        PIC ZZZ,ZZ9.

       01 REP-LINEA-FINAL.
          05 REP-FIN-DESC        PIC X(36).
          05 FILLER              PIC X(3)  VALUE " : ".
          05 REP-FIN-VALOR       PIC X(15).

          