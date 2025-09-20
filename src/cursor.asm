; Cuadrado de seleccion de 1 casilla
; a partir de la posicion en HL
Seleccion1x1:
   ; UL
   push HL
   ld DE, Selec_0
   call PintaBloque2x4Mask
   ; UR
   pop HL
   push HL
   ld DE, 6       ; x + 6 bytes
   add HL, DE
   ld DE, Selec_1
   call PintaBloque2x4Mask
   ; LL
   pop HL
   ld DE, #00F0   ; y + 24 lineas 
   add HL, DE
   jp NC, Seleccion1x1_Continua1
   ld DE, #C050
   add HL, DE
Seleccion1x1_Continua1:
   push HL
   ld DE, Selec_2
   call PintaBloque2x4Mask
   ; LR
   pop HL
   ld DE, 6       ; x + 6 bytes
   add HL, DE
   ld DE, Selec_3
   call PintaBloque2x4Mask
   ret

; Cuadrado de seleccion de 2 casillas
; verticales a partir de la posicion en HL
Seleccion2V:
   ; Primero hacemos una copia de toda la zona
   ; (casillas + vehiculo) para restaurarla 
   ; cuando el cursor salga de aqui. Ademas
   ; guardamos la direccion de memoria de video,
   ; la altura del sprite y su orientacion.
   ld IX, RESTAURA_VEHICULO
   ld (IX+0), L   ; Direccion de memoria de video del area
   ld (IX+1), H
   ld (IX+2), 28*2  ; Altura del area
   ld (IX+3), 1   ; Vertical
   push HL
   ld A, 28*2     ; 2 casillas
   call CopiaBloque14
   pop HL
   push HL
   ; UL
   ld DE, Selec_0
   call PintaBloque2x4Mask
   ; UR
   pop HL
   push HL
   ld DE, 6       ; x + 6 bytes
   add HL, DE
   ld DE, Selec_1
   call PintaBloque2x4Mask
   ; LL
   pop HL
   ld DE, #21E0  ; y + 52 lineas 
   add HL, DE
   jp NC, Seleccion2V_Continua1
   ld DE, #C050
   add HL, DE
Seleccion2V_Continua1:
   push HL
   ld DE, Selec_2
   call PintaBloque2x4Mask
   ; LR
   pop HL
   ld DE, 6       ; x + 6 bytes
   add HL, DE
   ld DE, Selec_3
   call PintaBloque2x4Mask
   ret

; Cuadrado de seleccion de 2 casillas
; horizontales a partir de la posicion en HL
Seleccion2H:
   ; Primero hacemos una copia de toda la zona
   ; (casillas + vehiculo) para restaurarla 
   ; cuando el cursor salga de aqui. Ademas
   ; guardamos la direccion de memoria de video,
   ; la altura del sprite y su orientacion.
   ld IX, RESTAURA_VEHICULO
   ld (IX+0), L   ; Direccion de memoria de video del area
   ld (IX+1), H
   ld (IX+2), 28  ; Anchura del area (2 casillas)
   ld (IX+3), 0   ; Horizontal
   push HL
   call CopiaBloque28
   pop HL
   push HL
   ; UL
   ld DE, Selec_0
   call PintaBloque2x4Mask
   ; UR
   pop HL
   push HL
   ld DE, 13       ; x + 13 bytes
   add HL, DE
   ld DE, Selec_1
   call PintaBloque2x4Mask
   ; LL
   pop HL
   ld DE,  #00F0   ; y + 24 lineas 
   add HL, DE
   jp NC, Seleccion2H_Continua1
   ld DE, #C050
   add HL, DE
Seleccion2H_Continua1:
   push HL
   ld DE, Selec_2
   call PintaBloque2x4Mask
   ; LR
   pop HL
   ld DE, 13       ; x + 13 bytes
   add HL, DE
   ld DE, Selec_3
   call PintaBloque2x4Mask
   ret

; Cuadrado de seleccion de 3 casillas
; verticales a partir de la posicion en HL
Seleccion3V:
   ; Primero hacemos una copia de toda la zona
   ; (casillas + vehiculo) para restaurarla 
   ; cuando el cursor salga de aqui. Ademas
   ; guardamos la direccion de memoria de video,
   ; la altura del sprite y su orientacion.
   ld IX, RESTAURA_VEHICULO
   ld (IX+0), L   ; Direccion de memoria de video del area
   ld (IX+1), H
   ld (IX+2), 28*3  ; Altura del area
   ld (IX+3), 1   ; Vertical
   push HL
   ld A, 28*3    ; 3 casillas
   call CopiaBloque14
   pop HL
   push HL
   ; UL
   ld DE, Selec_0
   call PintaBloque2x4Mask
   ; UR
   pop HL
   push HL
   ld DE, 6       ; x + 6 bytes
   add HL, DE
   ld DE, Selec_1
   call PintaBloque2x4Mask
   ; LL
   pop HL
   ld DE, #0320   ; y + 80 lineas 
   add HL, DE
   jp NC, Seleccion3V_Continua1
   ld DE, #C050
   add HL, DE
Seleccion3V_Continua1:
   push HL
   ld DE, Selec_2
   call PintaBloque2x4Mask
   ; LR
   pop HL
   ld DE, 6       ; x + 6 bytes
   add HL, DE
   ld DE, Selec_3
   call PintaBloque2x4Mask
   ret

; Cuadrado de seleccion de 3 casillas
; horizontales a partir de la posicion en HL
Seleccion3H:
   ; Primero hacemos una copia de toda la zona
   ; (casillas + vehiculo) para restaurarla 
   ; cuando el cursor salga de aqui. Ademas
   ; guardamos la direccion de memoria de video,
   ; la altura del sprite y su orientacion.
   ld IX, RESTAURA_VEHICULO
   ld (IX+0), L   ; Direccion de memoria de video del area
   ld (IX+1), H
   ld (IX+2), 42  ; Anchura del area (3 casillas)
   ld (IX+3), 0   ; Horizontal
   push HL
   call CopiaBloque42
   pop HL
   push HL
   ; UL
   ld DE, Selec_0
   call PintaBloque2x4Mask
   ; UR
   pop HL
   push HL
   ld DE, 20       ; x + 20 bytes
   add HL, DE
   ld DE, Selec_1
   call PintaBloque2x4Mask
   ; LL
   pop HL
   ld DE,  #00F0   ; y + 24 lineas 
   add HL, DE
   jp NC, Seleccion3H_Continua1
   ld DE, #C050
   add HL, DE
Seleccion3H_Continua1:
   push HL
   ld DE, Selec_2
   call PintaBloque2x4Mask
   ; LR
   pop HL
   ld DE, 20       ; x + 20 bytes
   add HL, DE
   ld DE, Selec_3
   call PintaBloque2x4Mask
   ret


; Pinta el cursor en la posicion POS_CURSOR
; Si en esa posicion hay un vehiculo, el cursor
; se pinta alrededor del mismo.
PintaCursor:
   ; Comprobamos si el cursor entra en una casilla
   ; ocupada por un vehiculo.
   ld A, (POS_CURSOR)
   ld HL, TABLERO
   ld D, 0
   ld E, A
   add HL, DE
   ld A, (HL)     ; Contenido de la casilla POS_CURSOR
   cp 0           ; Casilla vacia?
   jp NZ, PintaCursor_Vehiculo
   ; Calcula la posicion de memoria de video
   ; de la casilla POS_CURSOR
   ld A, (POS_CURSOR)
   ld HL, POS_CASILLAS  
   ld D, 0
   ld E, A        ; Casilla ocupada por el cursor
   add HL, DE
   add HL, DE     ; Posicion de memoria de video de la casilla del coche
   ld E, (HL)
   inc HL
   ld D, (HL)
   ex DE, HL      ; HL = memoria de video de la casilla a pintar
   call Seleccion1x1
   ret
PintaCursor_Vehiculo:
   ; Si el cursor esta en una casilla ocupada por un vehiculo
   ; se pinta con el tamaño correspondiente.
   call SeleccionaVehiculo
   ret


MueveCursorDerecha:
   ; Movimiento posible si el cursor no esta en 5, 11, 17, 23, 29  o 35
   ld A, (POS_CURSOR)
   cp 5
   ret Z
   cp 11
   ret Z
   cp 17
   ret Z
   cp 23
   ret Z
   cp 29
   ret Z
   cp 35
   ret Z
   ; Guardamos la casilla donde estaba el cursor para repintarla
   ld (REPINTA_CASILLA), A
   ; El cursor se mueve a la derecha (+1)
   inc A
   ld (POS_CURSOR), A
   ; Activamos el flag para repintar la casilla
   ; y el hueco en la siguiente interrupcion.
   ld A, 1
   ld (REPINTA_FLAG), A
   ret

MueveCursorIzquierda:
   ; Movimiento posible si el cursor no esta en 0, 6, 12, 18, 24, 30
   ld A, (POS_CURSOR)
   cp 0
   ret Z
   cp 6
   ret Z
   cp 12
   ret Z
   cp 18
   ret Z
   cp 24
   ret Z
   cp 30
   ret Z
   ; Guardamos la casilla donde estaba el cursor para repintarla
   ld (REPINTA_CASILLA), A
   ; El cursor se mueve a la izquierda (-1)
   dec A
   ld (POS_CURSOR), A
   ; Activamos el flag para repintar la casilla
   ; y el hueco en la siguiente interrupcion.
   ld A, 1
   ld (REPINTA_FLAG), A
   ret

MueveCursorArriba:
   ; Movimiento posible si el cursor no esta en 0..5
   ld A, (POS_CURSOR)
   cp 0
   ret Z
   cp 1
   ret Z
   cp 2
   ret Z
   cp 3
   ret Z
   cp 4
   ret Z
   cp 5
   ret Z
   ; Guardamos la casilla donde estaba el cursor para repintarla
   ld (REPINTA_CASILLA), A
   ; El cursor se mueve una fila hacia arriba (-6)
   sub 6
   ld (POS_CURSOR), A
   ; Activamos el flag para repintar la casilla
   ; y el hueco en la siguiente interrupcion.
   ld A, 1
   ld (REPINTA_FLAG), A
   ret

MueveCursorAbajo:
   ; Movimiento posible si el cursor no esta en 30..35
   ld A, (POS_CURSOR)
   cp 30
   ret Z
   cp 31
   ret Z
   cp 32
   ret Z
   cp 33
   ret Z
   cp 34
   ret Z
   cp 35
   ret Z
   ; Guardamos la casilla donde estaba el cursor para repintarla
   ld (REPINTA_CASILLA), A
   ; El cursor se mueve una fila hacia abajo (+6)
   add A, 6
   ld (POS_CURSOR), A
   ; Activamos el flag para repintar la casilla
   ; y el hueco en la siguiente interrupcion.
   ld A, 1
   ld (REPINTA_FLAG), A
   ret
   

; ***********************************************************
; Selecciona el coche A pintando las esquinas de seleccion
; alrededor del sprite completo
; ***********************************************************
SeleccionaVehiculo:
   ld IX, NIVEL_ACTUAL+2      ; IX = datos del coche 1
   ; Avanzamos IX hasta los datos del coche A.
   ; Ojo que A va de 1 a 16 (el 0 lo usamos para indicar
   ; casillas vacias en el tablero)
SeleccionaVehiculo_AvanzaPuntero:
   dec A          
   ld BC, 5
   jp Z, SeleccionaVehiculo_Inicio
   add IX, BC     ; IX = IX + (5*A)
   jp SeleccionaVehiculo_AvanzaPuntero
SeleccionaVehiculo_Inicio:
   ; Obtener la posicion en memoria de video de la primera casilla del vehiculo
   ld HL, POS_CASILLAS  ; Lista de posiciones de memoria de video de las casillas
   ld D, 0
   ld E, (IX+0)   ; Casilla ocupada por el coche
   add HL, DE
   add HL, DE     ; Posicion de memoria de video de la casilla del coche
   ld E, (HL)
   inc HL
   ld D, (HL)
   ex DE, HL      ; HL = memoria de video de la casilla a pintar
   ; Vertical u horizontal?
   ld A, (IX+1)
   cp 0           ; Si B = 0, horizontal
   jr Z, SeleccionaVehiculo_Horizontal
   ld A, (IX+2)   ; Tipo de coche: 1-12 dos casillas, 13-16 tres casillas
   cp 13
   jp C, SeleccionaVehiculo_Vertical2Casillas
   call Seleccion3V  ; Vehiculo vertical de 3 casillas
   ret
SeleccionaVehiculo_Vertical2Casillas:
   call Seleccion2V
   ret
SeleccionaVehiculo_Horizontal:
   ld A, (IX+2)   ; Tipo de coche: 1-12 dos casillas, 13-16 tres casillas
   cp 13
   jp C, SeleccionaVehiculo_Horizontal2Casillas
   call Seleccion3H
   ret
SeleccionaVehiculo_Horizontal2Casillas:
   call Seleccion2H
   ret
   