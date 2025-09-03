; ***********************************************************
; ColorPaleta: establece un color de la paleta
; D: pen number
; E: color number
; Modifica: BC
; ***********************************************************
ColorPaleta:
      ld BC, #7F00   ; Pen selection en gate array
      out (C), D     ; #7F00 + pen number
      out (C), E     ; #7F40 + color number
      ret

; ***********************************************************
; ColoresPaleta: establece una paleta completa
; HL: array de X colores
; B: numero de colores en el array
; Modifica: BC, HL, DE
; ***********************************************************
ColoresPaleta:
      ld D, 0        ; Indice del color
ColoresPaleta_Loop:
      ld E, (HL)
      push BC
      call ColorPaleta 
      pop BC
      inc D
      inc HL
      djnz ColoresPaleta_Loop
      ret

   
; ***********************************************************
; ModoPantalla: establece el modo grafico
; A = modo (0, 1 o 2)
; Modifica: BC
; ***********************************************************
ModoPantalla:
      ld BC, #7F8C   ; Upper#Lower ROM disabled
      add A, C
      out (C), A  ; #7F8C + modo pantalla
      ret

; ***********************************************************
; LimpiaPantalla: borra pantalla con color A
; A: byte a usar
; Modifica: HL, DE, BC
; ***********************************************************
LimpiaPantalla:
      ld HL, MEM_VIDEO
      ld E, L
      ld D, H
      inc DE         ; DE = HL + 1 (#C001)
      ld (HL), A     ; Byte a volcar en pantalla
      ld BC, MEM_VIDEO_TAM - 1 ; 16Kb - 1 (porque DE va uno por delante)
      ldir           ; Copia de HL (que siempre es 0) a DE (que es HL+1)
      ret            ; e incrementa HL y DE y decrementa BC

; ***********************************************************
; ColorBorde: establece el color del borde
; A: color elegido
; Modifica: BC
; ***********************************************************
ColorBorde:
      ld BC, #7F10
      out (C), C  ; Seleccion borde en gate array 
      out (C), A  ; Puerto #7F40 + color
      ret

; ***********************************************************
; VSync: espera al comienzo del retrazo vertical
; ***********************************************************
VSync:
      ld B, #F5            ;; PPI port B input
VSync_Bucle:
      in A, (C)            ;; [4] read PPI port B input
                           ;; (bit 0 = "1" if vsync is active,
                           ;;  or bit 0 = "0" if vsync is in-active)
      rra                  ;; [1] put bit 0 into carry flag
      jp NC, VSync_Bucle   ;; [3] if carry not set, loop, otherwise continue
      ret


; ***********************************************************
; PintaCoche2H: pinta un coche de longitud 2 en horizontal
; HL: destino en memoria de video
; DE: origen del sprite
; Modifica: DE, BC, HL, A
; ***********************************************************
PintaCoche2H:
         ld A, 28
PintaCoche2H_Bucle:
         ex DE, HL   ; HL origen del sprite, DE destino en pantalla
         ldi         ; Copiamos los 28 pixels (14 bytes) de ancho
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ld BC, #7F2 ; Primer pixel de la siguiente linea (#800 - 14 bytes) 
         ex DE, HL   ; Ahora, destino en memoria de video en HL
         add HL, BC
         jp NC, PintaCoche2H_SiguienteLinea
         ld BC, #C050
         add HL, BC
PintaCoche2H_SiguienteLinea
         dec A
         jp NZ, PintaCoche2H_Bucle
         ret   

; ***********************************************************
; PintaCoche2V: pinta un coche de longitud 2 en vertical.
; HL: destino en memoria de video
; DE: origen del sprite
; Modifica: DE, BC, HL, A
; ***********************************************************
PintaCoche2V:
         ld A, 56
PintaCoche2V_Bucle:
         ex DE, HL   ; HL origen del sprite, DE destino en pantalla
         ldi         ; Copiamos los 14 pixels (7 bytes) de ancho
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ld BC, #7F9 ; Primer pixel de la siguiente linea (#800 - 7 bytes) 
         ex DE, HL   ; Ahora, destino en memoria de video en HL
         add HL, BC
         jp NC, PintaCoche2V_SiguienteLinea
         ld BC, #C050
         add HL, BC
PintaCoche2V_SiguienteLinea
         dec A
         jp NZ, PintaCoche2V_Bucle
         ret            

; ***********************************************************
; PintaCoche3H: pinta un coche de longitud 3 en horizontal
; HL: destino en memoria de video
; DE: origen del sprite
; Modifica: DE, BC, HL, A
; ***********************************************************
PintaCoche3H:
         ld A, 28 
PintaCoche3H_Bucle:
         ex DE, HL   ; HL origen del sprite, DE destino en pantalla
         ldi         ; Copiamos los 42 pixels (21 bytes) de ancho
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi         
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi         
         ld BC, #7EB ; Primer pixel de la siguiente linea (#800 - 21 bytes) 
         ex DE, HL   ; Ahora, destino en memoria de video en HL
         add HL, BC
         jp NC, PintaCoche3H_SiguienteLinea
         ld BC, #C050
         add HL, BC
PintaCoche3H_SiguienteLinea
         dec A
         jp NZ, PintaCoche3H_Bucle
         ret  

; ***********************************************************
; PintaCoche3V: pinta un coche de longitud 3 en vertical.
; HL: destino en memoria de video
; DE: origen del sprite
; Modifica: DE, BC, HL, A
; ***********************************************************
PintaCoche3V:
         ld A, 84 
PintaCoche3V_Bucle:
         ex DE, HL   ; HL origen del sprite, DE destino en pantalla
         ldi         ; Copiamos los 14 pixels (7 bytes) de ancho
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ld BC, #7F9 ; Primer pixel de la siguiente linea (#800 - 21 bytes) 
         ex DE, HL   ; Ahora, destino en memoria de video en HL
         add HL, BC
         jp NC, PintaCoche3V_SiguienteLinea
         ld BC, #C050
         add HL, BC
PintaCoche3V_SiguienteLinea
         dec A
         jp NZ, PintaCoche3V_Bucle
         ret  
 
   ; ***********************************************************
; GuardaFondoPantalla: guarda A lineas completas de pixels
; en el buffer BUFFER_PANTALLA o viceversa.
; A: numero de lineas completas
; HL: direccion de memoria de video de origen
; HL tiene que estar alineada a una fila de texto (C000, C050, C0A0, C0F0...)
; ***********************************************************
GuardaFondoPantalla:
      ld DE, BUFFER_PANTALLA
GuardaFondoPantalla_Bucle:
      ; Copia una linea completa de la pantalla
      ld BC, 80    ; 80 bytes
      ldir
      ; Saltamos a la siguiente linea de pantalla
      ld BC, #7B0  ; #800 - 80 bytes del ultimo ldir
      add HL, BC
      jr NC, GuardaFondoPantalla_BucleCont   
      ld BC, #C050 ; Pasamos a la siguiente linea de texto
      add HL, BC    
GuardaFondoPantalla_BucleCont:        
      ; Hemos terminado?
      dec A
      cp 0
      jr NZ, GuardaFondoPantalla_Bucle
      ret

; ***********************************************************
; RestauraFondoPantalla: vuelve a pintar el fondo guardado
; en el buffer BUFFER_PANTALLA.
; A: numero de lineas completas
; HL: direccion de inicio de la memoria de video, alineada 
; a una fila de texto (C000, C050, C0A0, C0F0...)
; ***********************************************************
RestauraFondoPantalla:
      ld DE, BUFFER_PANTALLA
RestauraFondoPantalla_Bucle:
      ex DE, HL   ; HL->BUFFER_PANTALLA, DE->memoria de video
      ; Copia una linea completa de la pantalla
      ld BC, 80    ; 80 bytes
      ldir
      ; Saltamos a la siguiente linea de pantalla
      ld BC, #7B0
      ex DE, HL   ; HL->memoria de video, DE->BUFFER_PANTALLA
      add HL, BC
      jr NC, RestauraFondoPantalla_BucleCont   
      ld BC, #C050 ; Pasamos a la siguiente linea de texto
      add HL, BC    
RestauraFondoPantalla_BucleCont:           
      ; Hemos terminado?
      dec A
      cp 0
      jr NZ, RestauraFondoPantalla_Bucle
      ret 


; ***********************************************************
; LineaVertical: pinta una linea vertical de B pixels
; comenzando en la posicion HL con color A
; ***********************************************************
LineaVertical:
      ld (HL), A
      ld DE, #800
      add HL, DE
      jp NC, LineaVertical_Continua
      ld DE, #C050
      add HL, DE
LineaVertical_Continua:
      djnz LineaVertical
      ret

; ***********************************************************
; LineaHorizontal: pinta una linea horizontal de B bytes
; comenzando en la posicion HL con color A
; ***********************************************************
LineaHorizontal:
      ld (HL), A
      inc HL
      djnz LineaHorizontal
      ret


; ***********************************************************
; PintaBloque2x4: pinta un sprite de 2 pixels (1 byte)
; de ancho y 4 de alto, usado en los marcadores de seleccion
; HL: destino en memoria de video
; DE: origen del sprite
; Modifica: DE, BC, HL, A
; ***********************************************************
PintaBloque2x4:
         ld A, 4
PintaBloque2x4_Bucle:
         ex DE, HL   ; HL origen del sprite, DE destino en pantalla
         ldi         ; Copiamos 2 pixels (1 bytes) de ancho
         ld BC, #7FF ; Primer pixel de la siguiente linea (#800 - 1 bytes) 
         ex DE, HL   ; Ahora, destino en memoria de video en HL
         add HL, BC
         jp NC, PintaBloque2x4_SiguienteLinea
         ld BC, #C050
         add HL, BC
PintaBloque2x4_SiguienteLinea
         dec A
         jp NZ, PintaBloque2x4_Bucle
         ret 