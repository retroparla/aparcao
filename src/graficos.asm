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
; PintaBloque14: pinta un sprite de 14 pixels de ancho
; y A lineas de alto (usado para pintar las casillas y los
; vehiculos verticales)
; A: numero de lineas del sprite
; HL: destino en memoria de video
; DE: origen del sprite
; Modifica: DE, BC, HL, A
; ***********************************************************
PintaBloque14:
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
         jp NC, PintaBloque14_SiguienteLinea
         ld BC, #C050
         add HL, BC
PintaBloque14_SiguienteLinea
         dec A
         jp NZ, PintaBloque14
         ret          

; ***********************************************************
; PintaBloque28: pinta un sprite de 28 pixels de ancho
; y 28 lineas de alto (usado para pintar coches horizontales
; de 2 casillas)
; HL: destino en memoria de video
; DE: origen del sprite
; Modifica: DE, BC, HL, A
; ***********************************************************
PintaBloque28:
         ld A, 28
PintaBloque28_Bucle:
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
         jp NC, PintaBloque28_SiguienteLinea
         ld BC, #C050
         add HL, BC
PintaBloque28_SiguienteLinea
         dec A
         jp NZ, PintaBloque28_Bucle
         ret              


; ***********************************************************
; PintaBloque42: pinta un sprite de 42 pixels de ancho
; y 28 lineas de alto (usado para pintar coches horizontales
; de 3 casillas)
; HL: destino en memoria de video
; DE: origen del sprite
; Modifica: DE, BC, HL, A
; ***********************************************************
PintaBloque42:
         ld A, 28
PintaBloque42_Bucle:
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
         jp NC, PintaBloque42_SiguienteLinea
         ld BC, #C050
         add HL, BC
PintaBloque42_SiguienteLinea
         dec A
         jp NZ, PintaBloque42_Bucle
         ret   


; ***********************************************************
; PintaBloque14Mask: imprime sprite de 14 pixels de ancho 
; usando la tabla de mascaras (usado para los coches verticales)
; HL: destino en memoria de video
; A: alto del bloque (8 para tiles, 16 para sprites)
; DE: origen del sprite
; Modifica: DE, BC, HL, A
; ***********************************************************
PintaBloque14Mask:
   ld BC, TABLA_MASCARAS
   ex AF, AF'  ; Preservamos A (alto del bloque)

   ; Desenrollamos la rutina de copiado de una linea (7 bytes)
   ; Primer byte
   ld A, (DE)   ; Byte de pantalla en A
   ld C, A      ; B no varia, C es el indice en la tabla
   ld A, (BC)   ; Traemos el valor de la tabla
   and (HL)     ; AND con mascara
   or C         ; OR con sprite
   ld (HL), A   ; Volcamos a pantalla
   inc DE       ; Siguiente byte en sprite
   inc HL       ; Siguiente pixel en pantalla
   ; Segundo byte
   ld A, (DE)   ; Byte de pantalla en A
   ld C, A      ; B no varia, C es el indice en la tabla
   ld A, (BC)   ; Traemos el valor de la tabla
   and (HL)     ; AND con mascara
   or C         ; OR con sprite
   ld (HL), A   ; Volcamos a pantalla
   inc DE       ; Siguiente byte en sprite
   inc HL       ; Siguiente pixel en pantalla
   ; Tercer byte
   ld A, (DE)   ; Byte de pantalla en A
   ld C, A      ; B no varia, C es el indice en la tabla
   ld A, (BC)   ; Traemos el valor de la tabla
   and (HL)     ; AND con mascara
   or C         ; OR con sprite
   ld (HL), A   ; Volcamos a pantalla
   inc DE       ; Siguiente byte en sprite
   inc HL       ; Siguiente pixel en pantalla
   ; Cuarto byte
   ld A, (DE)   ; Byte de pantalla en A
   ld C, A      ; B no varia, C es el indice en la tabla
   ld A, (BC)   ; Traemos el valor de la tabla
   and (HL)     ; AND con mascara
   or C         ; OR con sprite
   ld (HL), A   ; Volcamos a pantalla
   inc DE       ; Siguiente byte en sprite
   inc HL       ; Siguiente pixel en pantalla      
   ; Quinto byte
   ld A, (DE)   ; Byte de pantalla en A
   ld C, A      ; B no varia, C es el indice en la tabla
   ld A, (BC)   ; Traemos el valor de la tabla
   and (HL)     ; AND con mascara
   or C         ; OR con sprite
   ld (HL), A   ; Volcamos a pantalla
   inc DE       ; Siguiente byte en sprite
   inc HL       ; Siguiente pixel en pantalla
   ; Sexto byte
   ld A, (DE)   ; Byte de pantalla en A
   ld C, A      ; B no varia, C es el indice en la tabla
   ld A, (BC)   ; Traemos el valor de la tabla
   and (HL)     ; AND con mascara
   or C         ; OR con sprite
   ld (HL), A   ; Volcamos a pantalla
   inc DE       ; Siguiente byte en sprite
   inc HL       ; Siguiente pixel en pantalla
   ; Septimo byte
   ld A, (DE)   ; Byte de pantalla en A
   ld C, A      ; B no varia, C es el indice en la tabla
   ld A, (BC)   ; Traemos el valor de la tabla
   and (HL)     ; AND con mascara
   or C         ; OR con sprite
   ld (HL), A   ; Volcamos a pantalla
   inc DE       ; Siguiente byte en sprite
   inc HL       ; Siguiente pixel en pantalla

   ld BC, #7F9 ; Primer pixel de la siguiente linea (#800 - 7 bytes) 
   add HL, BC
   jp NC, PintaBloque14Mask_SiguienteLinea
   ld BC, #C050
   add HL, BC
PintaBloque14Mask_SiguienteLinea
   ex AF, AF'  ; Recuperamos contador de lineas
   dec A
   jp NZ, PintaBloque14Mask
   ret

; ***********************************************************
; PintaBloque28Mask: imprime sprite de 28 pixels de ancho 
; usando la tabla de mascaras (usado para los coches horizontales
; que ocupan 2 casillas)
; HL: destino en memoria de video
; A: alto del bloque 
; DE: origen del sprite
; Modifica: DE, BC, HL, A
; ***********************************************************
PintaBloque28Mask:
   ld BC, TABLA_MASCARAS
   ex AF, AF'  ; Preservamos A (alto del bloque)

   ; Desenrollamos la rutina de copiado de una linea (14 bytes)
   ; Primer byte
   ld A, (DE)   ; Byte de pantalla en A
   ld C, A      ; B no varia, C es el indice en la tabla
   ld A, (BC)   ; Traemos el valor de la tabla
   and (HL)     ; AND con mascara
   or C         ; OR con sprite
   ld (HL), A   ; Volcamos a pantalla
   inc DE       ; Siguiente byte en sprite
   inc HL       ; Siguiente pixel en pantalla
   ; Segundo byte
   ld A, (DE)   ; Byte de pantalla en A
   ld C, A      ; B no varia, C es el indice en la tabla
   ld A, (BC)   ; Traemos el valor de la tabla
   and (HL)     ; AND con mascara
   or C         ; OR con sprite
   ld (HL), A   ; Volcamos a pantalla
   inc DE       ; Siguiente byte en sprite
   inc HL       ; Siguiente pixel en pantalla
   ; Tercer byte
   ld A, (DE)   ; Byte de pantalla en A
   ld C, A      ; B no varia, C es el indice en la tabla
   ld A, (BC)   ; Traemos el valor de la tabla
   and (HL)     ; AND con mascara
   or C         ; OR con sprite
   ld (HL), A   ; Volcamos a pantalla
   inc DE       ; Siguiente byte en sprite
   inc HL       ; Siguiente pixel en pantalla
   ; Cuarto byte
   ld A, (DE)   ; Byte de pantalla en A
   ld C, A      ; B no varia, C es el indice en la tabla
   ld A, (BC)   ; Traemos el valor de la tabla
   and (HL)     ; AND con mascara
   or C         ; OR con sprite
   ld (HL), A   ; Volcamos a pantalla
   inc DE       ; Siguiente byte en sprite
   inc HL       ; Siguiente pixel en pantalla      
   ; Quinto byte
   ld A, (DE)   ; Byte de pantalla en A
   ld C, A      ; B no varia, C es el indice en la tabla
   ld A, (BC)   ; Traemos el valor de la tabla
   and (HL)     ; AND con mascara
   or C         ; OR con sprite
   ld (HL), A   ; Volcamos a pantalla
   inc DE       ; Siguiente byte en sprite
   inc HL       ; Siguiente pixel en pantalla
   ; Sexto byte
   ld A, (DE)   ; Byte de pantalla en A
   ld C, A      ; B no varia, C es el indice en la tabla
   ld A, (BC)   ; Traemos el valor de la tabla
   and (HL)     ; AND con mascara
   or C         ; OR con sprite
   ld (HL), A   ; Volcamos a pantalla
   inc DE       ; Siguiente byte en sprite
   inc HL       ; Siguiente pixel en pantalla
   ; Septimo byte
   ld A, (DE)   ; Byte de pantalla en A
   ld C, A      ; B no varia, C es el indice en la tabla
   ld A, (BC)   ; Traemos el valor de la tabla
   and (HL)     ; AND con mascara
   or C         ; OR con sprite
   ld (HL), A   ; Volcamos a pantalla
   inc DE       ; Siguiente byte en sprite
   inc HL       ; Siguiente pixel en pantalla
   ; 8 byte
   ld A, (DE)   ; Byte de pantalla en A
   ld C, A      ; B no varia, C es el indice en la tabla
   ld A, (BC)   ; Traemos el valor de la tabla
   and (HL)     ; AND con mascara
   or C         ; OR con sprite
   ld (HL), A   ; Volcamos a pantalla
   inc DE       ; Siguiente byte en sprite
   inc HL       ; Siguiente pixel en pantalla
   ; 9 byte
   ld A, (DE)   ; Byte de pantalla en A
   ld C, A      ; B no varia, C es el indice en la tabla
   ld A, (BC)   ; Traemos el valor de la tabla
   and (HL)     ; AND con mascara
   or C         ; OR con sprite
   ld (HL), A   ; Volcamos a pantalla
   inc DE       ; Siguiente byte en sprite
   inc HL       ; Siguiente pixel en pantalla
   ; 10 byte
   ld A, (DE)   ; Byte de pantalla en A
   ld C, A      ; B no varia, C es el indice en la tabla
   ld A, (BC)   ; Traemos el valor de la tabla
   and (HL)     ; AND con mascara
   or C         ; OR con sprite
   ld (HL), A   ; Volcamos a pantalla
   inc DE       ; Siguiente byte en sprite
   inc HL       ; Siguiente pixel en pantalla
   ; 11 byte
   ld A, (DE)   ; Byte de pantalla en A
   ld C, A      ; B no varia, C es el indice en la tabla
   ld A, (BC)   ; Traemos el valor de la tabla
   and (HL)     ; AND con mascara
   or C         ; OR con sprite
   ld (HL), A   ; Volcamos a pantalla
   inc DE       ; Siguiente byte en sprite
   inc HL       ; Siguiente pixel en pantalla
   ; 12 byte
   ld A, (DE)   ; Byte de pantalla en A
   ld C, A      ; B no varia, C es el indice en la tabla
   ld A, (BC)   ; Traemos el valor de la tabla
   and (HL)     ; AND con mascara
   or C         ; OR con sprite
   ld (HL), A   ; Volcamos a pantalla
   inc DE       ; Siguiente byte en sprite
   inc HL       ; Siguiente pixel en pantalla
   ; 13 byte
   ld A, (DE)   ; Byte de pantalla en A
   ld C, A      ; B no varia, C es el indice en la tabla
   ld A, (BC)   ; Traemos el valor de la tabla
   and (HL)     ; AND con mascara
   or C         ; OR con sprite
   ld (HL), A   ; Volcamos a pantalla
   inc DE       ; Siguiente byte en sprite
   inc HL       ; Siguiente pixel en pantalla
   ; 14 byte
   ld A, (DE)   ; Byte de pantalla en A
   ld C, A      ; B no varia, C es el indice en la tabla
   ld A, (BC)   ; Traemos el valor de la tabla
   and (HL)     ; AND con mascara
   or C         ; OR con sprite
   ld (HL), A   ; Volcamos a pantalla
   inc DE       ; Siguiente byte en sprite
   inc HL       ; Siguiente pixel en pantalla

   ld BC, #7F2 ; Primer pixel de la siguiente linea (#800 - 14 bytes) 
   add HL, BC
   jp NC, PintaBloque28Mask_SiguienteLinea
   ld BC, #C050
   add HL, BC
PintaBloque28Mask_SiguienteLinea
   ex AF, AF'  ; Recuperamos contador de lineas
   dec A
   jp NZ, PintaBloque28Mask
   ret


; ***********************************************************
; PintaBloque42Mask: imprime sprite de 42 pixels de ancho 
; usando la tabla de mascaras (usado para los coches horizontales
; que ocupan 3 casillas)
; HL: destino en memoria de video
; A: alto del bloque 
; DE: origen del sprite
; Modifica: DE, BC, HL, A
; ***********************************************************
PintaBloque42Mask:
   ld BC, TABLA_MASCARAS
   ex AF, AF'  ; Preservamos A (alto del bloque)

   ; Desenrollamos la rutina de copiado de una linea (21 bytes)
   ; Primer byte
   ld A, (DE)   ; Byte de pantalla en A
   ld C, A      ; B no varia, C es el indice en la tabla
   ld A, (BC)   ; Traemos el valor de la tabla
   and (HL)     ; AND con mascara
   or C         ; OR con sprite
   ld (HL), A   ; Volcamos a pantalla
   inc DE       ; Siguiente byte en sprite
   inc HL       ; Siguiente pixel en pantalla
   ; Segundo byte
   ld A, (DE)   ; Byte de pantalla en A
   ld C, A      ; B no varia, C es el indice en la tabla
   ld A, (BC)   ; Traemos el valor de la tabla
   and (HL)     ; AND con mascara
   or C         ; OR con sprite
   ld (HL), A   ; Volcamos a pantalla
   inc DE       ; Siguiente byte en sprite
   inc HL       ; Siguiente pixel en pantalla
   ; Tercer byte
   ld A, (DE)   ; Byte de pantalla en A
   ld C, A      ; B no varia, C es el indice en la tabla
   ld A, (BC)   ; Traemos el valor de la tabla
   and (HL)     ; AND con mascara
   or C         ; OR con sprite
   ld (HL), A   ; Volcamos a pantalla
   inc DE       ; Siguiente byte en sprite
   inc HL       ; Siguiente pixel en pantalla
   ; Cuarto byte
   ld A, (DE)   ; Byte de pantalla en A
   ld C, A      ; B no varia, C es el indice en la tabla
   ld A, (BC)   ; Traemos el valor de la tabla
   and (HL)     ; AND con mascara
   or C         ; OR con sprite
   ld (HL), A   ; Volcamos a pantalla
   inc DE       ; Siguiente byte en sprite
   inc HL       ; Siguiente pixel en pantalla      
   ; Quinto byte
   ld A, (DE)   ; Byte de pantalla en A
   ld C, A      ; B no varia, C es el indice en la tabla
   ld A, (BC)   ; Traemos el valor de la tabla
   and (HL)     ; AND con mascara
   or C         ; OR con sprite
   ld (HL), A   ; Volcamos a pantalla
   inc DE       ; Siguiente byte en sprite
   inc HL       ; Siguiente pixel en pantalla
   ; Sexto byte
   ld A, (DE)   ; Byte de pantalla en A
   ld C, A      ; B no varia, C es el indice en la tabla
   ld A, (BC)   ; Traemos el valor de la tabla
   and (HL)     ; AND con mascara
   or C         ; OR con sprite
   ld (HL), A   ; Volcamos a pantalla
   inc DE       ; Siguiente byte en sprite
   inc HL       ; Siguiente pixel en pantalla
   ; Septimo byte
   ld A, (DE)   ; Byte de pantalla en A
   ld C, A      ; B no varia, C es el indice en la tabla
   ld A, (BC)   ; Traemos el valor de la tabla
   and (HL)     ; AND con mascara
   or C         ; OR con sprite
   ld (HL), A   ; Volcamos a pantalla
   inc DE       ; Siguiente byte en sprite
   inc HL       ; Siguiente pixel en pantalla
   ; 8 byte
   ld A, (DE)   ; Byte de pantalla en A
   ld C, A      ; B no varia, C es el indice en la tabla
   ld A, (BC)   ; Traemos el valor de la tabla
   and (HL)     ; AND con mascara
   or C         ; OR con sprite
   ld (HL), A   ; Volcamos a pantalla
   inc DE       ; Siguiente byte en sprite
   inc HL       ; Siguiente pixel en pantalla
   ; 9 byte
   ld A, (DE)   ; Byte de pantalla en A
   ld C, A      ; B no varia, C es el indice en la tabla
   ld A, (BC)   ; Traemos el valor de la tabla
   and (HL)     ; AND con mascara
   or C         ; OR con sprite
   ld (HL), A   ; Volcamos a pantalla
   inc DE       ; Siguiente byte en sprite
   inc HL       ; Siguiente pixel en pantalla
   ; 10 byte
   ld A, (DE)   ; Byte de pantalla en A
   ld C, A      ; B no varia, C es el indice en la tabla
   ld A, (BC)   ; Traemos el valor de la tabla
   and (HL)     ; AND con mascara
   or C         ; OR con sprite
   ld (HL), A   ; Volcamos a pantalla
   inc DE       ; Siguiente byte en sprite
   inc HL       ; Siguiente pixel en pantalla
   ; 11 byte
   ld A, (DE)   ; Byte de pantalla en A
   ld C, A      ; B no varia, C es el indice en la tabla
   ld A, (BC)   ; Traemos el valor de la tabla
   and (HL)     ; AND con mascara
   or C         ; OR con sprite
   ld (HL), A   ; Volcamos a pantalla
   inc DE       ; Siguiente byte en sprite
   inc HL       ; Siguiente pixel en pantalla
   ; 12 byte
   ld A, (DE)   ; Byte de pantalla en A
   ld C, A      ; B no varia, C es el indice en la tabla
   ld A, (BC)   ; Traemos el valor de la tabla
   and (HL)     ; AND con mascara
   or C         ; OR con sprite
   ld (HL), A   ; Volcamos a pantalla
   inc DE       ; Siguiente byte en sprite
   inc HL       ; Siguiente pixel en pantalla
   ; 13 byte
   ld A, (DE)   ; Byte de pantalla en A
   ld C, A      ; B no varia, C es el indice en la tabla
   ld A, (BC)   ; Traemos el valor de la tabla
   and (HL)     ; AND con mascara
   or C         ; OR con sprite
   ld (HL), A   ; Volcamos a pantalla
   inc DE       ; Siguiente byte en sprite
   inc HL       ; Siguiente pixel en pantalla
   ; 14 byte
   ld A, (DE)   ; Byte de pantalla en A
   ld C, A      ; B no varia, C es el indice en la tabla
   ld A, (BC)   ; Traemos el valor de la tabla
   and (HL)     ; AND con mascara
   or C         ; OR con sprite
   ld (HL), A   ; Volcamos a pantalla
   inc DE       ; Siguiente byte en sprite
   inc HL       ; Siguiente pixel en pantalla
   ; 15 byte
   ld A, (DE)   ; Byte de pantalla en A
   ld C, A      ; B no varia, C es el indice en la tabla
   ld A, (BC)   ; Traemos el valor de la tabla
   and (HL)     ; AND con mascara
   or C         ; OR con sprite
   ld (HL), A   ; Volcamos a pantalla
   inc DE       ; Siguiente byte en sprite
   inc HL       ; Siguiente pixel en pantalla
   ; 16 byte
   ld A, (DE)   ; Byte de pantalla en A
   ld C, A      ; B no varia, C es el indice en la tabla
   ld A, (BC)   ; Traemos el valor de la tabla
   and (HL)     ; AND con mascara
   or C         ; OR con sprite
   ld (HL), A   ; Volcamos a pantalla
   inc DE       ; Siguiente byte en sprite
   inc HL       ; Siguiente pixel en pantalla
   ; 17 byte
   ld A, (DE)   ; Byte de pantalla en A
   ld C, A      ; B no varia, C es el indice en la tabla
   ld A, (BC)   ; Traemos el valor de la tabla
   and (HL)     ; AND con mascara
   or C         ; OR con sprite
   ld (HL), A   ; Volcamos a pantalla
   inc DE       ; Siguiente byte en sprite
   inc HL       ; Siguiente pixel en pantalla
   ; 18 byte
   ld A, (DE)   ; Byte de pantalla en A
   ld C, A      ; B no varia, C es el indice en la tabla
   ld A, (BC)   ; Traemos el valor de la tabla
   and (HL)     ; AND con mascara
   or C         ; OR con sprite
   ld (HL), A   ; Volcamos a pantalla
   inc DE       ; Siguiente byte en sprite
   inc HL       ; Siguiente pixel en pantalla
   ; 19 byte
   ld A, (DE)   ; Byte de pantalla en A
   ld C, A      ; B no varia, C es el indice en la tabla
   ld A, (BC)   ; Traemos el valor de la tabla
   and (HL)     ; AND con mascara
   or C         ; OR con sprite
   ld (HL), A   ; Volcamos a pantalla
   inc DE       ; Siguiente byte en sprite
   inc HL       ; Siguiente pixel en pantalla
   ; 20 byte
   ld A, (DE)   ; Byte de pantalla en A
   ld C, A      ; B no varia, C es el indice en la tabla
   ld A, (BC)   ; Traemos el valor de la tabla
   and (HL)     ; AND con mascara
   or C         ; OR con sprite
   ld (HL), A   ; Volcamos a pantalla
   inc DE       ; Siguiente byte en sprite
   inc HL       ; Siguiente pixel en pantalla
   ; 21 byte
   ld A, (DE)   ; Byte de pantalla en A
   ld C, A      ; B no varia, C es el indice en la tabla
   ld A, (BC)   ; Traemos el valor de la tabla
   and (HL)     ; AND con mascara
   or C         ; OR con sprite
   ld (HL), A   ; Volcamos a pantalla
   inc DE       ; Siguiente byte en sprite
   inc HL       ; Siguiente pixel en pantalla

   ld BC, #7EB ; Primer pixel de la siguiente linea (#800 - 21 bytes) 
   add HL, BC
   jp NC, PintaBloque42Mask_SiguienteLinea
   ld BC, #C050
   add HL, BC
PintaBloque42Mask_SiguienteLinea
   ex AF, AF'  ; Recuperamos contador de lineas
   dec A
   jp NZ, PintaBloque42Mask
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
; de ancho y 4 de alto, usado en el bordillo alrededor del tablero.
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


; ***********************************************************
; PintaBloque2x4Mask: pinta un sprite de 2 pixels (1 byte)
; de ancho y 4 de alto con mascara, usado en los marcadores 
; de seleccion.
; HL: destino en memoria de video
; DE: origen del sprite
; Modifica: DE, BC, HL, A
; ***********************************************************
PintaBloque2x4Mask:
   ld A, 4     ; Numero de lineas del sprite
PintaBloque2x4Mask_Bucle:
   ld BC, TABLA_MASCARAS
   ex AF, AF'  ; Preservamos A (alto del bloque)

   ; Desenrollamos la rutina de copiado de una linea (1 bytes)
   ; Primer byte
   ld A, (DE)   ; Byte de pantalla en A
   ld C, A      ; B no varia, C es el indice en la tabla
   ld A, (BC)   ; Traemos el valor de la tabla
   and (HL)     ; AND con mascara
   or C         ; OR con sprite
   ld (HL), A   ; Volcamos a pantalla
   inc HL
   inc DE

   ld BC, #7FF ; Primer pixel de la siguiente linea (800-1)
   add HL, BC
   jp NC, PintaBloque2x4Mask_SiguienteLinea
   ld BC, #C050
   add HL, BC
PintaBloque2x4Mask_SiguienteLinea
   ex AF, AF'  ; Recuperamos contador de lineas
   dec A
   jp NZ, PintaBloque2x4Mask_Bucle
   ret


; ***********************************************************
; CopiaBloque14Pantalla: copia en DE la region 
; de la pantalla apuntada por HL con un ancho de 14 pixels
; (7 bytes) y un alto de A lineas
; ***********************************************************
CopiaBloque14Pantalla:
      ldi         ; Copiamos los 14 pixels (7 bytes) de ancho
      ldi
      ldi
      ldi
      ldi
      ldi
      ldi
      ld BC, #7F9 ; Primer pixel de la siguiente linea (#800 - 7 bytes) 
      add HL, BC
      jp NC, CopiaBloque14Pantalla_SiguienteLinea
      ld BC, #C050
      add HL, BC
CopiaBloque14Pantalla_SiguienteLinea
      dec A
      jp NZ, CopiaBloque14Pantalla
      ret     


; ***********************************************************
; CopiaBloque28Pantalla: copia en DE la region 
; de la pantalla apuntada por HL con un ancho de 28 pixels
; (14 bytes) y un alto de 28 lineas
; ***********************************************************
CopiaBloque28Pantalla:
      ld A, 28
CopiaBloque28Pantalla_Bucle:      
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
      add HL, BC
      jp NC, CopiaBloque28Pantalla_SiguienteLinea
      ld BC, #C050
      add HL, BC
CopiaBloque28Pantalla_SiguienteLinea
      dec A
      jp NZ, CopiaBloque28Pantalla_Bucle
      ret     


; ***********************************************************
; CopiaBloque42Pantalla: copia en DE la region 
; de la pantalla apuntada por HL con un ancho de 42 pixels
; (21 bytes) y un alto de 28 lineas
; ***********************************************************
CopiaBloque42Pantalla:
      ld A, 28
CopiaBloque42Pantalla_Bucle:      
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
      add HL, BC
      jp NC, CopiaBloque42Pantalla_SiguienteLinea
      ld BC, #C050
      add HL, BC
CopiaBloque42Pantalla_SiguienteLinea
      dec A
      jp NZ, CopiaBloque42Pantalla_Bucle
      ret     


; ***********************************************************
; Copia1Casilla: copia a DE el sprite apuntado
; por HL, que ocupa 1 unica casilla (7x28 bytes). 
; ***********************************************************
Copia1Casilla:
      ld BC, 7*28
      ldir 
      ret

; ***********************************************************
; Copia1CasillaOffset: copia a DE el sprite apuntado
; por HL, que ocupa 1 unica casilla (7x28 bytes). Despues
; de copiar una linea del sprite avanza un offset BC el
; puntero destino DE. Esto sirve para poder pintar 
; varios sprites de 1 casilla dentro de DOBLE_BUFFER, 
; por ejemplo cuando lo rellenamos con los colores del suelo 
; en las animaciones. 
; DE: destino en memoria
; HL: origen del sprite
; ***********************************************************
Copia1CasillaOffset:
      ld A, 28    ; Numero de lineas del sprite
Copia1CasillaOffset_Bucle:
      push BC
      ld BC, 7    ; 7 bytes por linea (14 pixels)
      ldir        ; Copia una linea completa
      pop BC
      ex DE, HL   ; Intercambiamos DE<->HL para poder hacer DE=DE+BC
      add HL, BC  ; Y aplica el offset a HL
      ex DE, HL
      dec A
      cp 0
      jp NZ, Copia1CasillaOffset_Bucle
      ret

; ***********************************************************
; Copia2Casillas: copia a DOBLE_BUFFER el sprite apuntado
; por HL, que ocupa dos casillas verticales (7x56 bytes)
; u horizontales (14x28 bytes), total 392 bytes.
; ***********************************************************
Copia2Casillas:
      ld DE, DOBLE_BUFFER
      ld BC, 392
      ldir
      ret

; ***********************************************************
; Copia3Casillas: copia a DOBLE_BUFFER el sprite apuntado
; por HL, que ocupa tres casillas verticales (7x84 bytes)
; u horizontales (21x28 bytes), total 588 bytes.
; ***********************************************************
Copia3Casillas:
      ld DE, DOBLE_BUFFER
      ld BC, 588
      ldir
      ret

; ***********************************************************
; Copia2CasillasMask: copia con mascara a DOBLE_BUFFER el sprite 
; apuntado por HL, que ocupa dos casillas verticales (7x56 bytes)
; u horizontales (14x28 bytes), total 392 bytes.
; ***********************************************************
Copia2CasillasMask:
      ld BC, 392   ; Contador de bytes 
      call CopiaCasillasMask
      ret

; ***********************************************************
; Copia3CasillasMask: copia con mascara a DOBLE_BUFFER el sprite 
; apuntado por HL, que ocupa tres casillas verticales (7x84 bytes)
; u horizontales (21x28 bytes), total 588 bytes.
; ***********************************************************
Copia3CasillasMask:
      ld BC, 588   ; Contador de bytes 
      call CopiaCasillasMask
      ret  

 ; ***********************************************************
; Copia2CasillasMaskOffset: copia con mascara a DOBLE_BUFFER el sprite 
; apuntado por HL, que ocupa dos casillas horizontales.
; Se aplica un offset de DOBLE_BUFFER_OFFSET para poder pintar
; dos casillas dentro de un buffer con espacio para cuatro.
; ***********************************************************
Copia2CasillasMaskOffset:
      push AF      ; Guarda el offset inicial
      ld A, 7*2   ; Ancho
      ld (COPIA_ANCHO), A
      ld A, 28   ; Alto
      ld (COPIA_ALTO), A
      ld A, 1*7   ; Desplazamiento entre lineas
      ld (COPIA_OFFSET), A
      pop AF      ; Recupera el offset inicial
      call CopiaCasillasMaskOffset
      ret  

; ***********************************************************
; Copia3CasillasMaskOffsetHor: copia con mascara a DOBLE_BUFFER el sprite 
; apuntado por HL, que ocupa tres casillas horizontales.
; Se aplica un offset de DOBLE_BUFFER_OFFSET para poder pintar
; tres casillas dentro de un buffer con espacio para cuatro.
; ***********************************************************
Copia3CasillasMaskOffsetHor:
      push AF      ; Guarda el offset inicial
      ld A, 7*3   ; Ancho
      ld (COPIA_ANCHO), A
      ld A, 28   ; Alto
      ld (COPIA_ALTO), A
      ld A, 1*7   ; Desplazamiento entre lineas
      ld (COPIA_OFFSET), A
      pop AF      ; Recupera el offset inicial
      call CopiaCasillasMaskOffset
      ret  

; ***********************************************************
; Copia3CasillasMaskOffsetVert: copia con mascara a DOBLE_BUFFER el sprite 
; apuntado por HL, que ocupa tres casillas horizontales.
; ***********************************************************
Copia3CasillasMaskOffsetVert:
      push AF      ; Guarda el offset inicial
      ld A, 7   ; Ancho
      ld (COPIA_ANCHO), A
      ld A, 28*3   ; Alto
      ld (COPIA_ALTO), A
      ld A, 0   ; Desplazamiento entre lineas
      ld (COPIA_OFFSET), A
      pop AF      ; Recupera el offset inicial
      call CopiaCasillasMaskOffset
      ret  

; ***********************************************************
; Copia2CasillasMaskOffsetVert: copia con mascara a DOBLE_BUFFER el sprite 
; apuntado por HL, que ocupa dos casillas horizontales.
; ***********************************************************
Copia2CasillasMaskOffsetVert:
      push AF      ; Guarda el offset inicial
      ld A, 7   ; Ancho
      ld (COPIA_ANCHO), A
      ld A, 28*2   ; Alto
      ld (COPIA_ALTO), A
      ld A, 0   ; Desplazamiento entre lineas
      ld (COPIA_OFFSET), A
      pop AF      ; Recupera el offset inicial
      call CopiaCasillasMaskOffset
      ret  

; ***********************************************************
; CopiaCasillasMask: copia con mascara a DOBLE_BUFFER el sprite 
; apuntado por HL que ocupa un total de BC bytes.
; A: desplazamiento al copiar (para mover el sprite)
; ***********************************************************
CopiaCasillasMask:
      push BC      ; Guarda BC, contador de bytes
      ld DE, DOBLE_BUFFER
      ex DE, HL
      ld BC, 0
      ld C, A     ; Sumamos el offset para desplazar el sprite
      add HL, BC
      ld BC, TABLA_MASCARAS
      exx          
      pop BC       ; Guarda el contador de bytes en BC'
CopiaCasillasMask_Bucle:      
      exx          ; Guardamos el contador de bytes (BC <=> BC')
      ld A, (DE)   ; Byte del sprite en A
      ld C, A      ; B no varia, C es el indice en la tabla
      ld A, (BC)   ; Traemos el valor de la tabla
      and (HL)     ; AND con mascara
      or C         ; OR con sprite
      ld (HL), A   ; Volcamos a DOBLE_BUFFER
      inc DE       ; Siguiente byte en sprite
      inc HL       ; Siguiente pixel en DOBLE_BUFFER
      exx          ; Recuperamos contador de bytes en BC
      dec BC       ; Decrementamos el contador de bytes
      ld A, 0
      or B         ; B == 0?
      jp NZ, CopiaCasillasMask_Bucle
      or C         ; C == 0? 
      jp NZ, CopiaCasillasMask_Bucle
      ret Z


;***********************************************************
; CopiaCasillasMaskOffset: copia con mascara a DOBLE_BUFFER el sprite 
; apuntado por HL que ocupa un total de COPIA_ANCHO bytes.
; de ancho y COPIA_ALTO lineas de alto. Ademas se aplica un offset
; de COPIA_OFFSET bytes tras copiar cada linea 
; para poder pintar sprites de 2 o 3 casillas dentro de un buffer de 4.
; A: desplazamiento inicial al copiar (para mover el sprite)
; ***********************************************************
CopiaCasillasMaskOffset:
      ld DE, DOBLE_BUFFER
      ex DE, HL   ; DE origen del sprite, HL destino en memoria (DOBLE_BUFFER)
      ld BC, 0
      ld C, A 
      add HL, BC  ; Aplicamos el offset inicial A
      ; Si el desplazamiento es hacia arriba o hacia abajo,
      ; tenemos que avanzar 7 bytes por cada unidad
      ; de desplazamiento para igualar la velocidad horizontal.
      ; En ActuallizaOffsetAnimacion ya se esta incrementando
      ; o decrementando el offset de 4 en 4.
      ld A, (DIR_ANIM)
      cp DIR_DERECHA
      jp Z, CopiaCasillasMaskOffset_Sigue
      cp DIR_IZQUIERDA
      jp Z, CopiaCasillasMaskOffset_Sigue
      add HL, BC  ; Multiplicamos el offset x 7
      add HL, BC  
      add HL, BC  
      add HL, BC  
      add HL, BC  
      add HL, BC  
CopiaCasillasMaskOffset_Sigue:
      ; Copia una linea del sprite (COPIA_ANCHO).
      ; Usamos B' como contador de bytes (COPIA_ANCHO)
      ; y C' como contador de lineas (COPIA_LINEAS)
      exx          ; Cambiamos al conjunto de registros alternativo
      ld A, (COPIA_ANCHO)
      ld B, A 
      ld A, (COPIA_ALTO)
      ld C, A 
      
CopiaCasillasMaskOffset_BucleAncho:
      exx          ; Volvemos a los registros originales
      ; Copia byte con mascara
      ld BC, TABLA_MASCARAS
      ld A, (DE)   ; Byte del sprite en A
      ld C, A      ; B no varia, C es el indice en la tabla
      ld A, (BC)   ; Traemos el valor de la tabla
      and (HL)     ; AND con mascara
      or C         ; OR con sprite
      ld (HL), A   ; Volcamos a DOBLE_BUFFER
      inc DE       ; Siguiente byte en sprite
      inc HL       ; Siguiente pixel en DOBLE_BUFFER
      exx          ; Cambiamos al contador de bytes B'
      djnz CopiaCasillasMaskOffset_BucleAncho 
      ; Linea terminada, reiniciamos contador de bytes y decrementamos 
      ; el contador de lineas. Sumamos el offset.
      exx          ; Registros originales
      ld BC, 0     ; Sumamos el offset entre lineas (COPIA_OFFSET)
      ld A, (COPIA_OFFSET)
      ld C, A 
      add HL, BC 
      exx          ; Registros alternativos
      ld A, (COPIA_ANCHO)     ; Reseteamos contador de bytes por linea
      ld B, A 
      dec C       ; Decrementamos el contador de lineas
      jp NZ, CopiaCasillasMaskOffset_BucleAncho ; Seguimos pintando
      exx         ; Restauramos registros originales antes de salir
      ret




; ***********************************************************
; PintaBloque56: pinta un sprite de 56 pixels de ancho
; y 28 lineas de alto (usado para pintar coches horizontales
; de 3 casillas moviendose)
; HL: destino en memoria de video
; DE: origen del sprite
; Modifica: DE, BC, HL, A
; ***********************************************************
PintaBloque56:
         ld A, 28
PintaBloque56_Bucle:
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
         ldi         
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi    
         ld BC, #7E4 ; Primer pixel de la siguiente linea (#800 - 28 bytes) 
         ex DE, HL   ; Ahora, destino en memoria de video en HL
         add HL, BC
         jp NC, PintaBloque56_SiguienteLinea
         ld BC, #C050
         add HL, BC
PintaBloque56_SiguienteLinea
         dec A
         jp NZ, PintaBloque56_Bucle
         ret   