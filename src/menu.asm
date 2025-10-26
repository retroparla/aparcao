MenuPrincipal:

   ; Logo (entrelazado)
   ld A, 28    ; Ancho
   ld (COPIA_ANCHO), A
   ld A, 20    ; Alto
   ld (COPIA_ALTO), A
   ld BC, #7C8; #800-ancho*2
   ;ld BC, #7EC; #800-ancho
   ;ld BC, #7F2; #800-ancho/2
   ld DE, Aparcao
   ld HL, #C2D0 + 12
   call PintaBloqueDoble

   ld A, 28    ; Ancho
   ld (COPIA_ANCHO), A
   ld A, 20    ; Alto
   ld (COPIA_ALTO), A
   ld BC, #7C8; #800-ancho*2
   ;ld BC, #7EC; #800-ancho
   ;ld BC, #7F2; #800-ancho/2
   ld DE, Aparcao
   ld HL, #CAD0 + 12
   call PintaBloqueDoble


MenuPrincipal_BucleAnimacion:

   ; Fila superior
   ld HL, #C140
   ld DE, Coche2H_00
   ld A, 28
   call PintaBloque28

   ld HL, #C140+16
   ld DE, Coche2H_01
   ld A, 28
   call PintaBloque28

   ld HL, #C140+32
   ld DE, Coche2H_02
   ld A, 28
   call PintaBloque28

   ld HL, #C140+48
   ld DE, Coche2H_03
   ld A, 28
   call PintaBloque28

   ld HL, #C140+64
   ld DE, Coche2H_04
   ld A, 28
   call PintaBloque28

   ; Fila inferior
   ld HL, #C500
   ld DE, Coche2H_05
   ld A, 28
   call PintaBloque28

   ld HL, #C500+16
   ld DE, Coche2H_07
   ld A, 28
   call PintaBloque28

   ld HL, #C500+32
   ld DE, Coche2H_08
   ld A, 28
   call PintaBloque28

   ld HL, #C500+48
   ld DE, Coche2H_10
   ld A, 28
   call PintaBloque28

   ld HL, #C500+64
   ld DE, Coche2H_11
   ld A, 28
   call PintaBloque28





   ; Fila superior
   ld HL, #C140
   ld DE, Coche2Hbis_00
   ld A, 28
   call PintaBloque28

   ld HL, #C140+16
   ld DE, Coche2Hbis_01
   ld A, 28
   call PintaBloque28

   ld HL, #C140+32
   ld DE, Coche2Hbis_02
   ld A, 28
   call PintaBloque28

   ld HL, #C140+48
   ld DE, Coche2Hbis_03
   ld A, 28
   call PintaBloque28

   ld HL, #C140+64
   ld DE, Coche2Hbis_04
   ld A, 28
   call PintaBloque28

   ; Fila inferior
   ld HL, #C500
   ld DE, Coche2Hbis_05
   ld A, 28
   call PintaBloque28

   ld HL, #C500+16
   ld DE, Coche2Hbis_07
   ld A, 28
   call PintaBloque28

   ld HL, #C500+32
   ld DE, Coche2Hbis_08
   ld A, 28
   call PintaBloque28

   ld HL, #C500+48
   ld DE, Coche2Hbis_10
   ld A, 28
   call PintaBloque28

   ld HL, #C500+64
   ld DE, Coche2Hbis_11
   ld A, 28
   call PintaBloque28

   jp MenuPrincipal_BucleAnimacion
   ret
