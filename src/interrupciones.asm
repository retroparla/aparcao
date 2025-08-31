; ***********************************************************
; Interrupcion 0: repinta el ultimo movimiento
; ***********************************************************

Interrupcion0:
      push HL
      push DE
      push BC
      push AF

      ; Prepara la siguiente interrupcion
      ld BC, Interrupcion1
      ld (#39), BC
      
      ;ld A, COLOR_BRIGHT_YELLOW
      ;call ColorBorde
      
Interrupcion0_Fin:

      pop AF
      pop BC
      pop DE
      pop HL
      ei
      reti
      
; ***********************************************************
; Interrupcion 1: comprueba si se ha alcanzado la solucion
; ***********************************************************

Interrupcion1:
      push HL
      push DE
      push BC
      push AF

      ; Prepara la siguiente interrupcion
      ld BC, Interrupcion2
      ld (#39), BC

      ;ld A, COLOR_BRIGHT_RED
      ;call ColorBorde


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
      
      ;ld A, COLOR_BRIGHT_WHITE
      ;call ColorBorde

      pop AF
      pop BC
      pop DE
      pop HL
      ei
      reti

; ***********************************************************
; Interrupcion 3: 
; ***********************************************************

Interrupcion3:
      push HL
      push DE
      push BC
      push AF

      ; Prepara la siguiente interrupcion
      ld BC, Interrupcion4
      ld (#39), BC

      ;ld A, COLOR_BRIGHT_GREEN
      ;call ColorBorde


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
      
      ;ld A, COLOR_BRIGHT_BLUE
      ;call ColorBorde
     

Interrupcion4_Fin:

      pop AF
      pop BC
      pop DE
      pop HL
      ei
      reti

; ***********************************************************
; Interrupcion 5: pinta el gato
; ***********************************************************

Interrupcion5:
      push HL
      push DE
      push BC
      push AF

      ; Prepara la siguiente interrupcion
      ld BC, Interrupcion0
      ld (#39), BC

      ;ld A, COLOR_BRIGHT_MAGENTA
      ;call ColorBorde

Interrupcion5_Fin:

      pop AF
      pop BC
      pop DE
      pop HL
      ei
      reti