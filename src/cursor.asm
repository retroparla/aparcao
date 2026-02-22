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
   ld DE, DOBLE_BUFFER  ; Guardamos aqui la captura de pantalla 
   call CopiaBloque14Pantalla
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
   ld DE, DOBLE_BUFFER  ; Guardamos aqui la captura de pantalla 
   call CopiaBloque28Pantalla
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
   ld DE, DOBLE_BUFFER  ; Guardamos aqui la captura de pantalla 
   call CopiaBloque14Pantalla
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
   ld DE, DOBLE_BUFFER  ; Guardamos aqui la captura de pantalla 
   call CopiaBloque42Pantalla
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
   ld A, 0        ; No hay vehiculo seleccionado ni activo
   ld (VEHICULO_SELECCIONADO), A
   ld A, CURSOR_LIBRE
   ld (MODO_CURSOR), A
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
   ; Antes que nada comprobamos si tenemos seleccionado un
   ; vehiculo HORIZONTAL. En ese caso, salimos siempre
   ; por la casilla frente al morro del coche para evitar
   ; tener que mover el cursor por el interior del vehiculo.
   ; Si se da este caso, simplemente actualizamos POS_CURSOR
   ; a la posicion del morro del coche y seguimos con la rutina.
   ld A, (VEHICULO_SELECCIONADO) ; Coche seleccionado?
   cp 0
   jp Z, MueveCursorDerecha_NoVehiculoSeleccionado ; No hay coche seleccionado
   ld IX, (VEHICULO_SELECCIONADO_PTR)   ; IX = Datos del vehiculo seleccionado
   ; (IX+0): posicion
   ; (IX+1): orientacion (0 horizontal, 1 vertical)
   ; (IX+2): tipo (1-12 dos casillas, 13-16 tres casillas)
   ld A, (IX+1)
   cp 0  ; Horizontal?
   jp NZ, MueveCursorDerecha_NoVehiculoSeleccionado   ; Si es vertical no hacemos nada
   ld A, (IX+2)   ; Tipo de coche, para saber cuantas casillas tiene (2 o 3)
   cp 13
   jp C, MueveCursorDerecha_Vehiculo2Casillas
   ld A, (IX+0)   ; Casilla del culo del vehiculo de 3 casillas
   add A, 2       ; El cursor estara en el morro del coche (culo+2)
   ld (POS_CURSOR), A
   jp MueveCursorDerecha_NoVehiculoSeleccionado ; Y seguimos con la rutina
MueveCursorDerecha_Vehiculo2Casillas:
   ld A, (IX+0)   ; Casilla del culo del vehiculo de 2 casillas
   inc A          ; El cursor estara en el morro del coche (culo+1)
   ld (POS_CURSOR), A
MueveCursorDerecha_NoVehiculoSeleccionado:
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
   ; Antes que nada comprobamos si tenemos seleccionado un
   ; vehiculo HORIZONTAL. En ese caso, salimos siempre
   ; por la casilla a la izquierda del coche para evitar
   ; tener que mover el cursor por el interior del vehiculo.
   ; Si se da este caso, simplemente actualizamos POS_CURSOR
   ; a la posicion del culo del coche y seguimos con la rutina.
   ld A, (VEHICULO_SELECCIONADO) ; Coche seleccionado?
   cp 0
   jp Z, MueveCursorIzquierda_NoVehiculoSeleccionado ; No hay coche seleccionado
   ld IX, (VEHICULO_SELECCIONADO_PTR)   ; IX = Datos del vehiculo seleccionado
   ; (IX+0): posicion
   ; (IX+1): orientacion (0 horizontal, 1 vertical)
   ; (IX+2): tipo (1-12 dos casillas, 13-16 tres casillas)
   ld A, (IX+1)
   cp 0  ; Horizontal?
   jp NZ, MueveCursorIzquierda_NoVehiculoSeleccionado   ; Si es vertical no hacemos nada
   ld A, (IX+0)   ; Casilla del culo del vehiculo (da igual si 2 o 3 casillas)
   ld (POS_CURSOR), A
MueveCursorIzquierda_NoVehiculoSeleccionado:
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
   ; Antes que nada comprobamos si tenemos seleccionado un
   ; vehiculo VERTICAL. En ese caso, salimos siempre
   ; por la casilla por encima coche para evitar
   ; tener que mover el cursor por el interior del vehiculo.
   ; Si se da este caso, simplemente actualizamos POS_CURSOR
   ; a la posicion del culo del coche y seguimos con la rutina.
   ld A, (VEHICULO_SELECCIONADO) ; Coche seleccionado?
   cp 0
   jp Z, MueveCursorArriba_NoVehiculoSeleccionado ; No hay coche seleccionado
   ld IX, (VEHICULO_SELECCIONADO_PTR)   ; IX = Datos del vehiculo seleccionado
   ; (IX+0): posicion
   ; (IX+1): orientacion (0 horizontal, 1 vertical)
   ; (IX+2): tipo (1-12 dos casillas, 13-16 tres casillas)
   ld A, (IX+1)
   cp 1  ; Vertical?
   jp NZ, MueveCursorArriba_NoVehiculoSeleccionado   ; Si es horizontal no hacemos nada
   ld A, (IX+0)   ; Casilla del culo del vehiculo (da igual si 2 o 3 casillas)
   ld (POS_CURSOR), A
MueveCursorArriba_NoVehiculoSeleccionado:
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
   ; Antes que nada comprobamos si tenemos seleccionado un
   ; vehiculo VERTICAL. En ese caso, salimos siempre
   ; por la casilla frente al morro del coche para evitar
   ; tener que mover el cursor por el interior del vehiculo.
   ; Si se da este caso, simplemente actualizamos POS_CURSOR
   ; a la posicion del morro del coche y seguimos con la rutina.
   ld A, (VEHICULO_SELECCIONADO) ; Coche seleccionado?
   cp 0
   jp Z, MueveCursorAbajo_NoVehiculoSeleccionado ; No hay coche seleccionado
   ld IX, (VEHICULO_SELECCIONADO_PTR)   ; IX = Datos del vehiculo seleccionado
   ; (IX+0): posicion
   ; (IX+1): orientacion (0 horizontal, 1 vertical)
   ; (IX+2): tipo (1-12 dos casillas, 13-16 tres casillas)
   ld A, (IX+1)
   cp 1  ; Vertical?
   jp NZ, MueveCursorAbajo_NoVehiculoSeleccionado   ; Si es horizontal no hacemos nada
   ld A, (IX+2)   ; Tipo de coche, para saber cuantas casillas tiene (2 o 3)
   cp 13
   jp C, MueveCursorAbajo_Vehiculo2Casillas
   ld A, (IX+0)   ; Casilla del culo del vehiculo de 3 casillas
   add A, 12       ; El cursor estara en el morro del coche (culo+12)
   ld (POS_CURSOR), A
   jp MueveCursorAbajo_NoVehiculoSeleccionado ; Y seguimos con la rutina
MueveCursorAbajo_Vehiculo2Casillas:
   ld A, (IX+0)   ; Casilla del culo del vehiculo de 2 casillas
   add A, 6          ; El cursor estara en el morro del coche (culo+6)
   ld (POS_CURSOR), A
MueveCursorAbajo_NoVehiculoSeleccionado:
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
   ld (VEHICULO_SELECCIONADO), A ; Guarda el coche seleccionado 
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
   ; Guardamos el puntero a los datos del vehiculo seleccionado
   ld HL, VEHICULO_SELECCIONADO_PTR 
   ld A, IXL
   ld (HL), A
   inc HL
   ld A, IXH
   ld (HL), A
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
   

; ***********************************************************
; Selecciona el vehiculo bajo el cursor (si existe) para
; poder moverlo o lo detiene si ya estaba activo.
; ***********************************************************
ActivaVehiculo:
   ; El jugador ha pulsado ENTER/FIRE para mover un vehiculo.
   ; Primero comprobamos si efectivamente hay un vehiculo
   ; bajo el cursor (VEHICULO_SELECCIONADO ya fue actualizado
   ; en el anterior movimiento del cursor)
   ld A, (VEHICULO_SELECCIONADO)
   cp 0
   ret Z    ; No hay vehiculo seleccionado, acabamos.
   ; Si el vehiculo ya estaba activo anteriormente, lo desactivamos.
   ld A, (MODO_CURSOR)
   cp CURSOR_ACTIVADO
   jp NZ, ActivaVehiculo_Sigue
   ; Desactivamos el flag para que termine la animacion
   ;;ld A, CURSOR_SELECCIONADO   
   ld A, CURSOR_ACTIVADO_FIN  ; Aseguramos que la animacion termine en frame 0
   ld (MODO_CURSOR), A
   ; Y restauramos el sprite original del vehiculos
   ;;call RestauraVehiculo
   ret
ActivaVehiculo_Sigue:
   ; Guardamos los punteros de los dos frames de la 
   ; animacion de este vehiculo para poder ir 
   ; pintandolos alternativamente mientras el 
   ; vehiculo este activo.
   ; En la rutina SeleccionaVehiculo ya se ha guardado
   ; un puntero a los datos del vehiculo en VEHICULO_SELECCIONADO_PTR.
   ; Necesitamos saber si el vehiculo esta en vertical u horizontal.
   ld A, (VEHICULO_SELECCIONADO_PTR)
   ld IXL, A
   ld A, (VEHICULO_SELECCIONADO_PTR+1)
   ld IXH, A
   ld C, (IX+2)   ; Tipo de coche
   ld A, (IX+1)   ; Orientacion
   cp 0
   jp Z, ActivaVehiculo_Horizontal
   ld HL, SPRITES_VERTICALES_2   ; Lista de los segundos sprites verticales
   push HL  ; Los guardamos para usarlos despues
   ld HL, SPRITES_VERTICALES     ; Lista de los primeros sprites verticales
   jp ActivaVehiculo_GuardaFrames
ActivaVehiculo_Horizontal:
   ld HL, SPRITES_HORIZONTALES_2   ; Lista de los segundos sprites horizontales
   push HL  ; Los guardamos para usarlos despues
   ld HL, SPRITES_HORIZONTALES     ; Lista de los primeros sprites horizontales
ActivaVehiculo_GuardaFrames:
   ld B, 0        ; En C ya esta el tipo del vehiculo
   add HL, BC     ; Avanzamos HL hasta el sprite del vehiculo C
   add HL, BC     ; x2 porque son words
   ld DE, FRAME_ANIM_0  ; Aqui guardamos el puntero al primer frame de la animacion
   ld A, (HL)
   ld (DE), A
   inc DE
   inc HL
   ld A, (HL)
   ld (DE), A
   pop HL         ; El puntero a la lista de segundos frames lo habiamos guardado antes
   add HL, BC     ; Avanzamos HL hasta el sprite del vehiculo C
   add HL, BC     ; x2 porque son words
   ld DE, FRAME_ANIM_1  ; Aqui guardamos el puntero al segundo frame de la animacion
   ld A, (HL)     ; Repetimos el proceso para sacar el puntero al segundo frame
   ld (DE), A
   inc DE
   inc HL
   ld A, (HL)
   ld (DE), A
   ; Activamos el flag de animacion para que empiece el ciclo de 
   ; pintado de frames en las siguientes iteraciones del bucle principal
   ld A, CURSOR_ACTIVADO
   ld (MODO_CURSOR), A
   ; Finalmente, borramos la seleccion del cursor pintando la captura
   ; que hicimos cuando el jugador selecciono el vehiculo
   ;call RestauraVehiculo
   ret
