; ***********************************************************
; Interrupcion 0: repinta el ultimo movimiento de cursor o vehiculo
; ***********************************************************

Interrupcion0:
      push HL
      push DE
      push BC
      push AF

      ; Prepara la siguiente interrupcion
      ld BC, Interrupcion1
      ld (#39), BC
      
      ld A, COLOR_BRIGHT_YELLOW
      call ColorBorde
      
      ; El flag de repintado esta a 1 si ha habido
      ; un movimiento en el anterior frame
      ld A, (REPINTA_FLAG)
      cp 1
      jr NZ, Interrupcion0_Fin

      ; Hay que repintar las casillas del cursor
      call PintaCursor
      ;call RepintaCasilla

Interrupcion0_Fin:

      pop AF
      pop BC
      pop DE
      pop HL
      ei
      reti
      
; ***********************************************************
; Interrupcion 1: 
; ***********************************************************

Interrupcion1:
      push HL
      push DE
      push BC
      push AF

      ; Prepara la siguiente interrupcion
      ld BC, Interrupcion2
      ld (#39), BC

      ld A, COLOR_BRIGHT_RED
      call ColorBorde


Interrupcion1_Fin:      

      pop AF
      pop BC
      pop DE
      pop HL
      ei
      reti

; ***********************************************************
; Interrupcion 2: lee el teclado
; ***********************************************************

Interrupcion2:
      push HL
      push DE
      push BC
      push AF

      ; Prepara la siguiente interrupcion
      ld BC, Interrupcion3
      ld (#39), BC
      
      ld A, COLOR_BRIGHT_WHITE
      call ColorBorde

      ; Reseteamos el flag de repintado
      ld A, 0
      ld (REPINTA_FLAG), A

      ; Lee el teclado completo
      call LeerTeclado

      pop AF
      pop BC
      pop DE
      pop HL
      ei
      reti

; ***********************************************************
; Interrupcion 3: mueve el cursor/vehiculo
; ***********************************************************

Interrupcion3:
      push HL
      push DE
      push BC
      push AF

      ; Prepara la siguiente interrupcion
      ld BC, Interrupcion4
      ld (#39), BC

      ld A, COLOR_BRIGHT_GREEN
      call ColorBorde

      ld HL, TECLAS_PULSADAS
      ld D, (HL)

      ; Si sigue pulsada la misma tecla, ignorarla
      ; para evitar repeticiones
      ld A, (TECLA_PULSADA)
      cp 0
      jr Z, Interrupcion3_CompruebaTeclas ; No habia tecla pulsada antes
      cp D
      jr Z, Interrupcion3_Fin ; Sigue pulsada la misma tecla, fin      

      ; Comprobamos si estamos en modo CURSOR o en modo VEHICULO
      ; ...

Interrupcion3_CompruebaTeclas:
      ; Derecha?
      bit KEY_RIGHT, D
      jr Z, Interrupcion3_CompruebaIzquierda
      call MueveCursorDerecha
      jr Interrupcion3_GuardaTecla

Interrupcion3_CompruebaIzquierda:
      ; Izquierda?
      bit KEY_LEFT, D
      jr Z, Interrupcion3_CompruebaArriba
      call MueveCursorIzquierda
      jr Interrupcion3_GuardaTecla

Interrupcion3_CompruebaArriba:
      ; Arriba?
      bit KEY_UP, D
      jr Z, Interrupcion3_CompruebaAbajo
      call MueveCursorArriba
      jr Interrupcion3_GuardaTecla

Interrupcion3_CompruebaAbajo:
      ; Abajo?
      bit KEY_DOWN, D
      jr Z, Interrupcion3_CompruebaEscape
      call MueveCursorAbajo
      jr Interrupcion3_GuardaTecla

Interrupcion3_CompruebaEscape:
      ; ESC?
      bit KEY_ESCAPE, D
      jr Z, Interrupcion3_GuardaTecla
      ; pop AF      ; Restauramos la pila y confirmamos salida
      ; pop BC
      ; pop DE
      ; pop HL      
      ; jp ReiniciarJuego      

Interrupcion3_GuardaTecla
      ; Guardar la tecla pulsada antes de salir
      ld A, D
      ld (TECLA_PULSADA), A


Interrupcion3_Fin:

      pop AF
      pop BC
      pop DE
      pop HL
      ei
      reti

; ***********************************************************
; Interrupcion 4: 
; ***********************************************************

Interrupcion4:
      push HL
      push DE
      push BC
      push AF

      ; Prepara la siguiente interrupcion
      ld BC, Interrupcion5
      ld (#39), BC
      
      ld A, COLOR_BRIGHT_BLUE
      call ColorBorde
     

Interrupcion4_Fin:

      pop AF
      pop BC
      pop DE
      pop HL
      ei
      reti

; ***********************************************************
; Interrupcion 5: 
; ***********************************************************

Interrupcion5:
      push HL
      push DE
      push BC
      push AF

      ; Prepara la siguiente interrupcion
      ld BC, Interrupcion0
      ld (#39), BC

      ld A, COLOR_BRIGHT_MAGENTA
      call ColorBorde

      ; El flag de repintado esta a 1 si ha habido
      ; un movimiento en el anterior frame
      ld A, (REPINTA_FLAG)
      cp 1
      jr NZ, Interrupcion5_Fin
      ; Hay que repintar las casillas del cursor
      call RepintaCasilla

Interrupcion5_Fin:

      pop AF
      pop BC
      pop DE
      pop HL
      ei
      reti