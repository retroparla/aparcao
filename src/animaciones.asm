;**********************************************************
; Cuando el jugador selecciona un vehiculo y pulsar ENTER/FIRE
; el vehiculo comienza el ciclo de animacion de dos fotogramas
; para indicar que esta arrancado y listo para moverse.
; Controlamos la velocidad de la animacion mediante el contador
; FRAME_CONT. Cada frame es pintado en tres pasos:
; 1. Pintamos en DOBLE_BUFFER el fondo de dos o tres casillas.
; 2. Pintamos en DOBLE_BUFFER el sprite del vehiculo (con mascara).
; 3. Copiamos DOBLE_BUFFER a la memoria de video.
; De esta forma usamos DOBLE_BUFFER para preparar el siguiente 
; sprite sin procuparnos del tiempo que tarde en hacerlo.
;***********************************************************
AnimacionVehiculoActivo:
   ; Cambiamos de frame cada ANIM_VEL ciclos
   ld A, (FRAME_CONT)
   cp ANIM_VEL
   jp NZ, AnimacionVehiculoActivo_Fin  ; Todavia no toca
   ld A, 0
   ld (FRAME_CONT), A   ; Reseteamos contador de frames
   ld A, (FRAME_NUM)    ; Frame a pintar (0 o 1)
   cp 0
   jp NZ, AnimacionVehiculoActivo_Frame1
   ld A, 1
   ld (FRAME_NUM), A    ; Siguiente frame 1
   ld BC, FRAME_ANIM_0  ; Sprite que vamos a pintar
   push BC
   jp AnimacionVehiculoActivo_Pinta
AnimacionVehiculoActivo_Frame1:
   ; Si el estado es CURSOR_ACTIVADO_FIN y ya hemos pintado
   ; el frame 0, salimos!
   ld A, (MODO_CURSOR)
   cp CURSOR_ACTIVADO_FIN
   jp NZ, AnimacionVehiculoActivo_Frame1Cont
   ld A, CURSOR_SELECCIONADO
   ld (MODO_CURSOR), A 
   ; Fin de la animacion de vehiculo activo.
   ; Volvemos a mostrar el cursor alrededor del vehiculo.
   ld A, (VEHICULO_SELECCIONADO)
   call SeleccionaVehiculo
   ret 
AnimacionVehiculoActivo_Frame1Cont:
   ld A, 0
   ld (FRAME_NUM), A    ; Siguiente frame 0
   ld BC, FRAME_ANIM_1  ; Sprite que vamos a pintar
   push BC

AnimacionVehiculoActivo_Pinta:
   ld A, (VEHICULO_SELECCIONADO_PTR)   ; IX = Datos del vehiculo seleccionado
   ld IXL, A   
   ld A, (VEHICULO_SELECCIONADO_PTR+1)
   ld IXH, A

   ; El procedimiento es distinto segun el vehiculo sea
   ; horizontal o vertical y el numero de casillas que ocupa.

   ; Horizontal (0) o vertical (1)?
   ld A, (IX+1)
   cp 0
   jp NZ, AnimacionVehiculoActivo_PintaVertical

   ; Vehiculos horizontales

   ; Paso 1: pintar el suelo en DOBLE_BUFFER 
   ; Miramos el numero de casillas que ocupa el vehiculo
   ld A, (IX+2)   ; Tipo de vehiculo (1-12 dos casillas, 13-16 tres casillas)
   cp 13
   jp C, AnimacionVehiculoActivo_PintaHorizontal2Casillas

   ; Vehiculos horizontales de 3 casillas

   ; Buscamos el sprite del suelo de las tres casillas que ocupa el vehiculo
   ld HL, COLOR_CASILLAS
   ld A, (IX+0)   ; Posicion de la casilla
   ld B, 0
   ld C, A
   add HL, BC
   add HL, BC     ; HL apunta al sprite de la primera casilla que ocupa el vehiculo
   ld E, (HL)
   inc HL
   ld D, (HL)
   push DE        ; Guardamos el sprite de la casilla 1
   inc HL         ; Puntero al sprite de la casilla 2
   ld E, (HL)
   inc HL
   ld D, (HL)
   push DE        ; Guardamos el sprite de la casilla 2
   inc HL         ; Puntero al sprite de la casilla 3
   ld E, (HL)
   inc HL
   ld D, (HL)
   push DE        ; Guardamos el sprite de la casilla 3 (el mismo que la 1)

   ; Pintamos las tres casillas del suelo sacando los punteros de la pila.
   ; Nota: los hemos metido 1-2-3 y los sacamos 3-2-1, pero como el suelo
   ; es un tablero de ajedrez y alterna los dos colores da exactamente igual.
   pop HL         ; El sprite de la casilla 3/1 en HL
   ld DE, DOBLE_BUFFER
   ld BC, 14       ; Offset 14 para no pintar la segunda y tercera casilla!
   call Copia1CasillaOffset
   pop HL         ; El sprite de la casilla 2 en HL
   ld DE, DOBLE_BUFFER+7  ; Inicio de la segunda casilla
   ld BC, 14      ; Offset 14 para no pintar la tercera y primera casilla!
   call Copia1CasillaOffset
   pop HL         ; El sprite de la casilla 1/3 en HL
   ld DE, DOBLE_BUFFER+14  ; Inicio de la tercera casilla
   ld BC, 14      ; Offset 14 para no pintar la primera y segunda casilla!
   call Copia1CasillaOffset

   ; Paso 2: pintar con mascara el vehiculo en DOBLE_BUFFER
   pop BC
   ld A, (BC)     ; BC es el puntero al sprite
   ld L, A
   inc BC
   ld A, (BC)
   ld H, A        ; HL = origen del sprite
   ld A, 0        ; Pintar sin desplazamiento
   call Copia3CasillasMask  ; HL -> DOBLE_BUFFER

   ; Paso 3: volcar DOBLE_BUFFER en pantalla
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
   ld DE, DOBLE_BUFFER  ; Origen del sprite
   call VSync     ; Ojo, esperamos al retrazo de la pantalla
   call PintaBloque42
   ret

AnimacionVehiculoActivo_PintaHorizontal2Casillas:

   ; Vehiculos horizontales de dos casillas

   ; Buscamos el sprite del suelo de las dos casillas que ocupa el vehiculo
   ld HL, COLOR_CASILLAS
   ld A, (IX+0)   ; Posicion de la casilla
   ld B, 0
   ld C, A
   add HL, BC
   add HL, BC     ; HL apunta al sprite de la primera casilla que ocupa el vehiculo
   ld E, (HL)
   inc HL
   ld D, (HL)
   push DE        ; Guardamos el sprite de la casilla 1
   inc HL         ; Puntero al sprite de la casilla 2
   ld E, (HL)
   inc HL
   ld D, (HL)
   push DE        ; Guardamos el sprite de la casilla 2

   ; Pintamos las dos casillas del suelo sacando los punteros de la pila.
   ; Como hemos metido primero la 1 y luego la 2, las pintamos 
   ; en orden inverso.
   ld A, (IX+0)   ; Posicion del coche (numero de casilla)

   pop HL         ; Sprite de la casilla numero 2
   ld DE, DOBLE_BUFFER+7   ; La segunda casilla comienza 7 bytes despues de la primera
   ld BC, 7       ; Offset 7 para no pintar la primera casilla!
   call Copia1CasillaOffset

   pop HL         ; Sprite de la casilla numero 1
   ld DE, DOBLE_BUFFER
   ld BC, 7       ; Offset 7 para no pintar la segunda casilla!
   call Copia1CasillaOffset

   ; Paso 2: pintar con mascara el vehiculo en DOBLE_BUFFER
   pop BC
   ld A, (BC)     ; BC es el puntero al sprite
   ld L, A
   inc BC
   ld A, (BC)
   ld H, A        ; HL = origen del sprite
   ld A, 0        ; Pintar sin desplazamiento
   call Copia2CasillasMask  ; HL -> DOBLE_BUFFER


   ; Paso 3: volcar DOBLE_BUFFER en pantalla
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
   ld DE, DOBLE_BUFFER  ; Origen del sprite
   call VSync     ; Ojo, esperamos al retrazo de la pantalla
   call PintaBloque28
   ret

AnimacionVehiculoActivo_PintaVertical:

   ; Vehiculos verticales

   ; Paso 1: pintar el suelo en DOBLE_BUFFER 
   ; Miramos el numero de casillas que ocupa el vehiculo
   ld A, (IX+2)   ; Tipo de vehiculo (1-12 dos casillas, 13-16 tres casillas)
   cp 13
   jp C, AnimacionVehiculoActivo_PintaVertical2Casillas

   ; Vehiculos verticales de 3 casillas

   ; Buscamos el sprite del suelo de las tres casillas que ocupa el vehiculo
   ld HL, COLOR_CASILLAS
   ld A, (IX+0)   ; Posicion de la casilla
   ld B, 0
   ld C, A
   add HL, BC
   add HL, BC     ; HL apunta al sprite de la primera casilla que ocupa el vehiculo
   ld E, (HL)
   inc HL
   ld D, (HL)
   push DE        ; Guardamos el sprite de la casilla 1
   ld BC, 11      ; La segunda casilla esta a 11 bytes de la primera en la tabla!
   add HL, BC     ; Puntero al sprite de la casilla 2
   ld E, (HL)
   inc HL
   ld D, (HL)
   push DE        ; Guardamos el sprite de la casilla 2
   add HL, BC     ; Puntero al sprite de la casilla 3 (11 bytes mas en la tabla)
   ld E, (HL)
   inc HL
   ld D, (HL)
   push DE        ; Guardamos el sprite de la casilla 3 (el mismo que la 1)

   ; Pintamos las tres casillas del suelo sacando los punteros de la pila.
   ; Nota: los hemos metido 1-2-3 y los sacamos 3-2-1, pero como el suelo
   ; es un tablero de ajedrez y alterna los dos colores da exactamente igual.
   ; En vertical no necesitamos offset como en horizontal!
   pop HL         ; El sprite de la casilla 3/1 en HL
   ld DE, DOBLE_BUFFER
   call Copia1Casilla
   pop HL         ; El sprite de la casilla 2 en HL
   ld DE, DOBLE_BUFFER+7*28  ; Inicio de la segunda casilla
   call Copia1Casilla
   pop HL         ; El sprite de la casilla 1/3 en HL
   ld DE, DOBLE_BUFFER+7*28*2  ; Inicio de la tercera casilla
   call Copia1Casilla

   ; Paso 2: pintar con mascara el vehiculo en DOBLE_BUFFER
   pop BC
   ld A, (BC)     ; BC es el puntero al sprite
   ld L, A
   inc BC
   ld A, (BC)
   ld H, A        ; HL = origen del sprite
   ld A, 0        ; Pintar sin desplazamiento
   call Copia3CasillasMask  ; HL -> DOBLE_BUFFER

   ; Paso 3: volcar DOBLE_BUFFER en pantalla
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
   ld DE, DOBLE_BUFFER  ; Origen del sprite
   call VSync     ; Ojo, esperamos al retrazo de la pantalla
   ld A, 28*3     ; 3 casillas de alto
   call PintaBloque14
   ret

AnimacionVehiculoActivo_PintaVertical2Casillas:

   ; Vehiculos verticales de 2 casillas

   ; Buscamos el sprite del suelo de las dos casillas que ocupa el vehiculo
   ld HL, COLOR_CASILLAS
   ld A, (IX+0)   ; Posicion de la casilla
   ld B, 0
   ld C, A
   add HL, BC
   add HL, BC     ; HL apunta al sprite de la primera casilla que ocupa el vehiculo
   ld E, (HL)
   inc HL
   ld D, (HL)
   push DE        ; Guardamos el sprite de la casilla 1
   ld BC, 11      ; La segunda casilla esta a 11 bytes de la primera en la tabla!
   add HL, BC     ; Puntero al sprite de la casilla 2
   ld E, (HL)
   inc HL
   ld D, (HL)
   push DE        ; Guardamos el sprite de la casilla 2

   ; Pintamos las dos casillas del suelo sacando los punteros de la pila.
   ; Como la segunda casilla es la primera en la pila, las pintamos
   ; en ese orden (primero la segunda, despues la primera)
   pop HL         ; El sprite de la casilla 2 en HL
   ld DE, DOBLE_BUFFER+7*28 ; Inicio de la segunda casilla
   call Copia1Casilla
   pop HL         ; El sprite de la casilla 1 en HL
   ld DE, DOBLE_BUFFER  ; Inicio de la segunda casilla
   call Copia1Casilla

   ; Paso 2: pintar con mascara el vehiculo en DOBLE_BUFFER
   pop BC
   ld A, (BC)     ; BC es el puntero al sprite
   ld L, A
   inc BC
   ld A, (BC)
   ld H, A        ; HL = origen del sprite
   ld A, 0        ; Pintar sin desplazamiento
   call Copia2CasillasMask  ; HL -> DOBLE_BUFFER

   ; Paso 3: volcar DOBLE_BUFFER en pantalla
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
   ld DE, DOBLE_BUFFER  ; Origen del sprite
   call VSync     ; Ojo, esperamos al retrazo de la pantalla
   ld A, 28*2     ; 3 casillas de alto
   call PintaBloque14
   ret

AnimacionVehiculoActivo_Fin:
   ; Incrementamos el contador de frames y salimos
   inc A
   ld (FRAME_CONT), A
   ret



;**********************************************************
; Similar a AnimacionVehiculoActivo pero este rutina se usa
; cuando el vehiculo comienza a moverse en una direccion.
; En este caso usamos DOBLE_BUFFER con tres o cuatro casillas
; para que quepa tanto el vehiculo como la casilla a la 
; que se desplaza. El moviento se va controlando con la
; variable OFFSET_ANIM_ACTUAL que se va incrementando 
; hasta llegar a OFFSET_ANIM_FINAL.
; Controlamos la velocidad de la animacion mediante el contador
; FRAME_CONT. Cada frame es pintado en tres pasos:
; 1. Pintamos en DOBLE_BUFFER el fondo de tres o cuatro casillas.
; 2. Pintamos en DOBLE_BUFFER el sprite del vehiculo (con mascara)
; desplazado tantos pixels/lineas como indique OFFSET_ANIM_ACTUAL.
; 3. Copiamos DOBLE_BUFFER a la memoria de video.
; De esta forma usamos DOBLE_BUFFER para preparar el siguiente 
; sprite sin procuparnos del tiempo que tarde en hacerlo.
;***********************************************************
AnimacionVehiculoMovimiento:
   ; Cambiamos de frame cada ANIM_VEL ciclos
   ld A, (FRAME_CONT)
   cp ANIM_VEL
   jp NZ, AnimacionVehiculoMovimiento_Fin  ; Todavia no toca
   ld A, 0
   ld (FRAME_CONT), A   ; Reseteamos contador de frames
   ld A, (FRAME_NUM)    ; Frame a pintar (0 o 1)
   cp 0
   jp NZ, AnimacionVehiculoMovimiento_Frame1
   ld A, 1
   ld (FRAME_NUM), A    ; Siguiente frame 1
   ld BC, FRAME_ANIM_0  ; Sprite que vamos a pintar
   push BC
   jp AnimacionVehiculoMovimiento_Pinta
AnimacionVehiculoMovimiento_Frame1:
   ld A, 0
   ld (FRAME_NUM), A    ; Siguiente frame 0
   ld BC, FRAME_ANIM_1  ; Sprite que vamos a pintar
   push BC

AnimacionVehiculoMovimiento_Pinta:
   ld A, (VEHICULO_SELECCIONADO_PTR)   ; IX = Datos del vehiculo seleccionado
   ld IXL, A   
   ld A, (VEHICULO_SELECCIONADO_PTR+1)
   ld IXH, A

   ; El procedimiento es distinto segun el vehiculo sea
   ; horizontal o vertical, el numero de casillas que ocupa
   ; y la direccion del movimiento.

   ; Horizontal (0) o vertical (1)?
   ld A, (IX+1)
   cp 0
   jp NZ, AnimacionVehiculoMovimiento_PintaVertical

   ; Vehiculos horizontales

   ; Paso 1: pintar el suelo en DOBLE_BUFFER 
   ; Miramos el numero de casillas que ocupa el vehiculo
   ld A, (IX+2)   ; Tipo de vehiculo (1-12 dos casillas, 13-16 tres casillas)
   cp 13
   jp C, AnimacionVehiculoMovimiento_PintaHorizontal2Casillas

   ; Vehiculos horizontales de 3 casillas

   ; Buscamos el sprite del suelo de las tres casillas que ocupa el vehiculo mas
   ; la casilla libre a la que se va a desplazar
   ld HL, COLOR_CASILLAS
   ld A, (IX+0)   ; Posicion de la casilla
   ld B, 0
   ld C, A
   ; Si vamos hacia la izquierda, el buffer empieza en casilla - 1
   ld A, (DIR_ANIM)
   cp DIR_IZQUIERDA
   jp NZ, AnimacionVehiculoMovimiento_3CasillasDerecha
   dec C
AnimacionVehiculoMovimiento_3CasillasDerecha:
   add HL, BC
   add HL, BC     ; HL apunta al sprite de la primera casilla que ocupa el vehiculo
   ld E, (HL)
   inc HL
   ld D, (HL)
   push DE        ; Guardamos el sprite de la casilla 1
   inc HL         ; Puntero al sprite de la casilla 2
   ld E, (HL)
   inc HL
   ld D, (HL)
   push DE        ; Guardamos el sprite de la casilla 2
   inc HL         ; Puntero al sprite de la casilla 3
   ld E, (HL)
   inc HL
   ld D, (HL)
   push DE        ; Guardamos el sprite de la casilla 3 (el mismo que la 1)
   inc HL         ; Puntero al sprite de la casilla 4
   ld E, (HL)
   inc HL
   ld D, (HL)
   push DE        ; Guardamos el sprite de la casilla 4 (el mismo que la 2)

   ; Pintamos las cuatro casillas del suelo sacando los punteros de la pila.
   pop HL         ; El sprite de la casilla 4 en HL
   ld DE, DOBLE_BUFFER+21  ; Inicio de la cuarta casilla
   ld BC, 21       ; Offset 21 para no pintar las otras tres casillas!
   call Copia1CasillaOffset
   pop HL         ; El sprite de la casilla 3 en HL
   ld DE, DOBLE_BUFFER+14  ; Inicio de la tercera casilla
   ld BC, 21       ; Offset 21 para no pintar las otras tres casillas!
   call Copia1CasillaOffset
   pop HL         ; El sprite de la casilla 2 en HL
   ld DE, DOBLE_BUFFER+7  ; Inicio de la segunda casilla
   ld BC, 21       ; Offset 21 para no pintar las otras tres casillas!
   call Copia1CasillaOffset
   pop HL         ; El sprite de la casilla 1 en HL
   ld DE, DOBLE_BUFFER  ; Inicio de la primera casilla
   ld BC, 21       ; Offset 21 para no pintar las otras tres casillas!
   call Copia1CasillaOffset

   ; Paso 2: pintar con mascara el vehiculo en DOBLE_BUFFER
   pop BC
   ld A, (BC)     ; BC es el puntero al sprite
   ld L, A
   inc BC
   ld A, (BC)
   ld H, A        ; HL = origen del sprite
   ld A, (OFFSET_ANIM_ACTUAL) ; Pintar con el desplazamiento actual
   call Copia3CasillasMaskOffsetHor  ; HL -> DOBLE_BUFFER


   ; Paso 3: volcar DOBLE_BUFFER en pantalla
   ; Obtener la posicion en memoria de video de la primera casilla del vehiculo
   ld HL, POS_CASILLAS  ; Lista de posiciones de memoria de video de las casillas
   ld D, 0
   ld E, (IX+0)   ; Casilla ocupada por el coche
   ; Si vamos hacia la izquierda, el buffer empieza en casilla - 1
   ld A, (DIR_ANIM)
   cp DIR_IZQUIERDA
   jp NZ, AnimacionVehiculoMovimiento_3CasillasVuelcaDerecha
   dec E
AnimacionVehiculoMovimiento_3CasillasVuelcaDerecha:
   add HL, DE
   add HL, DE     ; Posicion de memoria de video de la casilla del coche
   ld E, (HL)
   inc HL
   ld D, (HL)
   ex DE, HL      ; HL = memoria de video de la casilla a pintar
   ld DE, DOBLE_BUFFER  ; Origen del sprite
   call VSync     ; Ojo, esperamos al retrazo de la pantalla
   call PintaBloque56

   ; Incrementamos el offset actual si no hemos llegado ya al final
   ; o lo reseteamos en caso contrario
   ; Primero guardamos la direccion actual en E para comprobarla despues
   ld A, (DIR_ANIM)
   ld E, A 
   call ActualizaOffsetAnimacion    

   ; Si ya hemos terminado la animacion, actualizamos
   ; la posicion del vehiculo y la matriz del tablero.
   ld A, (DIR_ANIM)
   cp DIR_STOP    ; Fin?
   ret NZ         ; No ha terminado la animacion, salimos
   ; Seguimos por aqui porque DIR_ANIM es DIR_STOP y 
   ; la animacion ya ha terminado.
   ; En E tenemos la direccion en la que iba el vehiculo 
   ; antes de que la actualizara ActualizaOffsetAnimacion
   ; Si vamos hacia la izquierda, decrementamos
   ld A, E
   cp DIR_IZQUIERDA
   jp Z, AnimacionVehiculoMovimiento_3CasillasDecrementa
   ld A, (IX+0)   ; Actualizamos la posicion del vehiculo (derecha = incrementa)
   inc A 
   ld (IX+0), A 
   call ActualizaMatrizTablero
   ld A, (POS_CURSOR)   ; Actualizamos la posicion del cursor
   inc A
   ld (POS_CURSOR), A
   ret
AnimacionVehiculoMovimiento_3CasillasDecrementa:
   ld A, (IX+0)   ; Actualizamos la posicion del vehiculo (izquierda = decrementa)
   dec A 
   ld (IX+0), A 
   call ActualizaMatrizTablero
   ld A, (POS_CURSOR)   ; Actualizamos la posicion del cursor
   dec A
   ld (POS_CURSOR), A
   ret

AnimacionVehiculoMovimiento_PintaHorizontal2Casillas:

   ; Vehiculos horizontales de dos casillas

   ; Buscamos el sprite del suelo de las dos casillas que ocupa el vehiculo mas
   ; la casilla libre a la que se va a desplazar   
   ld HL, COLOR_CASILLAS
   ld A, (IX+0)   ; Posicion de la casilla
   ld B, 0
   ld C, A
   ; Si vamos hacia la izquierda, el buffer empieza en casilla - 1
   ld A, (DIR_ANIM)
   cp DIR_IZQUIERDA
   jp NZ, AnimacionVehiculoMovimiento_2CasillasDerecha
   dec C
AnimacionVehiculoMovimiento_2CasillasDerecha:
   add HL, BC
   add HL, BC     ; HL apunta al sprite de la primera casilla que ocupa el vehiculo
   ld E, (HL)
   inc HL
   ld D, (HL)
   push DE        ; Guardamos el sprite de la casilla 1
   inc HL         ; Puntero al sprite de la casilla 2
   ld E, (HL)
   inc HL
   ld D, (HL)
   push DE        ; Guardamos el sprite de la casilla 2
   inc HL         ; Puntero al sprite de la casilla 3
   ld E, (HL)
   inc HL
   ld D, (HL)
   push DE        ; Guardamos el sprite de la casilla 3

   ; Pintamos las dos casillas del suelo sacando los punteros de la pila.
   ; Las hemos metido 1-2-3 y las sacamos 3-2-1, pero da lo mismo.
   ld A, (IX+0)   ; Posicion del coche (numero de casilla)

   pop HL         ; Sprite de la casilla numero 3
   ld DE, DOBLE_BUFFER+14   ; La tercera casilla comienza 14 bytes despues de la primera
   ld BC, 14       ; Offset 7 para no pintar las otras dos casilla!
   call Copia1CasillaOffset

   pop HL         ; Sprite de la casilla numero 2
   ld DE, DOBLE_BUFFER+7   ; La segunda casilla comienza 7 bytes despues de la primera
   ld BC, 14       ; Offset 7 para no pintar las otras dos casilla!
   call Copia1CasillaOffset

   pop HL         ; Sprite de la casilla numero 1
   ld DE, DOBLE_BUFFER
   ld BC, 14       ; Offset 7 para no pintar las otras dos casilla!
   call Copia1CasillaOffset

   ; Paso 2: pintar con mascara el vehiculo en DOBLE_BUFFER
   pop BC
   ld A, (BC)     ; BC es el puntero al sprite
   ld L, A
   inc BC
   ld A, (BC)
   ld H, A        ; HL = origen del sprite
   ld A, (OFFSET_ANIM_ACTUAL) ; Pintar con el desplazamiento actual
   call Copia2CasillasMaskOffset  ; HL -> DOBLE_BUFFER

   ; Paso 3: volcar DOBLE_BUFFER en pantalla
   ; Obtener la posicion en memoria de video de la primera casilla del vehiculo
   ld HL, POS_CASILLAS  ; Lista de posiciones de memoria de video de las casillas
   ld D, 0
   ld E, (IX+0)   ; Casilla ocupada por el coche
   ; Si vamos hacia la izquierda, el buffer empieza en casilla - 1
   ld A, (DIR_ANIM)
   cp DIR_IZQUIERDA
   jp NZ, AnimacionVehiculoMovimiento_2CasillasVuelcaDerecha
   dec E
AnimacionVehiculoMovimiento_2CasillasVuelcaDerecha:
   add HL, DE
   add HL, DE     ; Posicion de memoria de video de la casilla del coche
   ld E, (HL)
   inc HL
   ld D, (HL)
   ex DE, HL      ; HL = memoria de video de la casilla a pintar
   ld DE, DOBLE_BUFFER  ; Origen del sprite
   call VSync     ; Ojo, esperamos al retrazo de la pantalla
   call PintaBloque42
   
   ; Incrementamos el offset actual si no hemos llegado ya al final
   ; o lo reseteamos en caso contrario
   ; Primero guardamos la direccion actual en E para comprobarla despues
   ld A, (DIR_ANIM)
   ld E, A 
   call ActualizaOffsetAnimacion    

   ; Si ya hemos terminado la animacion, actualizamos
   ; la posicion del vehiculo y la matriz del tablero
   ld A, (DIR_ANIM)
   cp DIR_STOP    ; Fin?
   ret NZ         ; No ha terminado la animacion, salimos
   ; Seguimos por aqui porque DIR_ANIM es DIR_STOP y 
   ; la animacion ya ha terminado.
   ; En E tenemos la direccion en la que iba el vehiculo 
   ; antes de que la actualizara ActualizaOffsetAnimacion
   ; Si vamos hacia la izquierda, decrementamos
   ld A, E
   cp DIR_IZQUIERDA
   jp Z, AnimacionVehiculoMovimiento_2CasillasDecrementa
   ld A, (IX+0)   ; Actualizamos la posicion del vehiculo (derecha = incrementa)
   inc A 
   ld (IX+0), A 
   call ActualizaMatrizTablero
   ld A, (POS_CURSOR)   ; Actualizamos la posicion del cursor
   inc A
   ld (POS_CURSOR), A
   ret
AnimacionVehiculoMovimiento_2CasillasDecrementa:
   ld A, (IX+0)   ; Actualizamos la posicion del vehiculo (izquierda = decrementa)
   dec A 
   ld (IX+0), A 
   call ActualizaMatrizTablero
   ld A, (POS_CURSOR)   ; Actualizamos la posicion del cursor
   dec A
   ld (POS_CURSOR), A
   ret

AnimacionVehiculoMovimiento_PintaVertical:

   ; Vehiculos verticales

   ; Paso 1: pintar el suelo en DOBLE_BUFFER 
   ; Miramos el numero de casillas que ocupa el vehiculo
   ld A, (IX+2)   ; Tipo de vehiculo (1-12 dos casillas, 13-16 tres casillas)
   cp 13
   jp C, AnimacionVehiculoMovimiento_PintaVertical2Casillas

   ; Vehiculos verticales de 3 casillas

   ; Buscamos el sprite del suelo de las tres casillas que ocupa el vehiculo mas
   ; la casilla libre a la que se va a desplazar
   ld HL, COLOR_CASILLAS
   ld A, (IX+0)   ; Posicion de la casilla
   ld B, 0
   ld C, A
   ; Si vamos hacia arriba, el buffer empieza en casilla - 6
   ld A, (DIR_ANIM)
   cp DIR_ARRIBA
   jp NZ, AnimacionVehiculoMovimiento_3CasillasVerticalAbajo
   ld A, C
   sub 6
   ld C, A
AnimacionVehiculoMovimiento_3CasillasVerticalAbajo:
   add HL, BC
   add HL, BC     ; HL apunta al sprite de la primera casilla que ocupa el vehiculo
   ld BC, 11      ; Para pasar de una casilla a la de abajo
   ld E, (HL)
   inc HL
   ld D, (HL)
   push DE        ; Guardamos el sprite de la casilla 1
   add HL, BC     ; Puntero al sprite de la casilla 2
   ld E, (HL)
   inc HL
   ld D, (HL)
   push DE        ; Guardamos el sprite de la casilla 2
   add HL, BC     ; Puntero al sprite de la casilla 3 
   ld E, (HL)
   inc HL
   ld D, (HL)
   push DE        ; Guardamos el sprite de la casilla 3
   add HL, BC     ; Puntero al sprite de la casilla 4
   ld E, (HL)
   inc HL
   ld D, (HL)
   push DE        ; Guardamos el sprite de la casilla 4 

   ; Pintamos las cuatro casillas del suelo sacando los punteros de la pila.
   ; En vertical no necesitamos offset como en horizontal!
   pop HL         ; El sprite de la casilla 4 en HL
   ld DE, DOBLE_BUFFER+7*28*3  ; Inicio de la cuarta casilla
   call Copia1Casilla
   pop HL         ; El sprite de la casilla 4 en HL
   ld DE, DOBLE_BUFFER+7*28*2 ; Inicio de la tercera casilla
   call Copia1Casilla
   pop HL         ; El sprite de la casilla 3 en HL
   ld DE, DOBLE_BUFFER+7*28  ; Inicio de la segunda casilla
   call Copia1Casilla
   pop HL         ; El sprite de la casilla 1 en HL
   ld DE, DOBLE_BUFFER  ; Inicio de la primera casilla
   call Copia1Casilla

   ; Paso 2: pintar con mascara el vehiculo en DOBLE_BUFFER
   pop BC
   ld A, (BC)     ; BC es el puntero al sprite
   ld L, A
   inc BC
   ld A, (BC)
   ld H, A        ; HL = origen del sprite
   ld A, (OFFSET_ANIM_ACTUAL) ; Pintar con el desplazamiento actual
   call Copia3CasillasMaskOffsetVert  ; HL -> DOBLE_BUFFER

   ; Paso 3: volcar DOBLE_BUFFER en pantalla
   ; Obtener la posicion en memoria de video de la primera casilla del vehiculo
   ld HL, POS_CASILLAS  ; Lista de posiciones de memoria de video de las casillas
   ld D, 0
   ld E, (IX+0)   ; Casilla ocupada por el coche
   ; Si vamos hacia arriba, el buffer empieza en casilla - 6
   ld A, (DIR_ANIM)
   cp DIR_ARRIBA
   jp NZ, AnimacionVehiculoMovimiento_3CasillasVuelcaAbajo
   ld A, E
   sub 6
   ld E, A
AnimacionVehiculoMovimiento_3CasillasVuelcaAbajo:
   add HL, DE
   add HL, DE     ; Posicion de memoria de video de la casilla del coche
   ld E, (HL)
   inc HL
   ld D, (HL)
   ex DE, HL      ; HL = memoria de video de la casilla a pintar
   ld DE, DOBLE_BUFFER  ; Origen del sprite
   call VSync     ; Ojo, esperamos al retrazo de la pantalla
   ld A, 28*4     ; 3 casillas de alto
   call PintaBloque14
   
   ; Incrementamos el offset actual si no hemos llegado ya al final
   ; o lo reseteamos en caso contrario
   ; Primero guardamos la direccion actual en E para comprobarla despues
   ld A, (DIR_ANIM)
   ld E, A 
   call ActualizaOffsetAnimacion  

   ; Si ya hemos terminado la animacion, actualizamos
   ; la posicion del vehiculo y la matriz del tablero.
   ld A, (DIR_ANIM)
   cp DIR_STOP    ; Fin?
   ret NZ         ; No ha terminado la animacion, salimos
   ; Seguimos por aqui porque DIR_ANIM es DIR_STOP y 
   ; la animacion ya ha terminado.
   ; En E tenemos la direccion en la que iba el vehiculo 
   ; antes de que la actualizara ActualizaOffsetAnimacion
   ; Si vamos hacia arriba, decrementamos
   ld A, E
   cp DIR_ARRIBA
   jp Z, AnimacionVehiculoMovimiento_3CasillasVerticalDecrementa
   ld A, (IX+0)   ; Actualizamos la posicion del vehiculo (derecha = incrementa)
   add A, 6 
   ld (IX+0), A 
   call ActualizaMatrizTablero
   ld A, (POS_CURSOR)   ; Actualizamos la posicion del cursor
   add A, 6
   ld (POS_CURSOR), A
   ret
AnimacionVehiculoMovimiento_3CasillasVerticalDecrementa:
   ld A, (IX+0)   ; Actualizamos la posicion del vehiculo (izquierda = decrementa)
   sub 6 
   ld (IX+0), A 
   call ActualizaMatrizTablero
   ld A, (POS_CURSOR)   ; Actualizamos la posicion del cursor
   sub 6
   ld (POS_CURSOR), A
   ret

AnimacionVehiculoMovimiento_PintaVertical2Casillas:

   ; Vehiculos verticales de 2 casillas

   ; Buscamos el sprite del suelo de las dos casillas que ocupa el vehiculo mas
   ; la casilla libre a la que se va a desplazar   
   ld HL, COLOR_CASILLAS
   ld A, (IX+0)   ; Posicion de la casilla
   ld B, 0
   ld C, A
   ; Si vamos hacia arriba, el buffer empieza en casilla - 6
   ld A, (DIR_ANIM)
   cp DIR_ARRIBA
   jp NZ, AnimacionVehiculoMovimiento_2CasillasVerticalAbajo
   ld A, C
   sub 6
   ld C, A
AnimacionVehiculoMovimiento_2CasillasVerticalAbajo:
   add HL, BC
   add HL, BC     ; HL apunta al sprite de la primera casilla que ocupa el vehiculo
   ld E, (HL)
   inc HL
   ld D, (HL)
   push DE        ; Guardamos el sprite de la casilla 1
   ld BC, 11      ; La siguiente casilla esta a 11 bytes de la primera en la tabla!
   add HL, BC     ; Puntero al sprite de la casilla 2
   ld E, (HL)
   inc HL
   ld D, (HL)
   push DE        ; Guardamos el sprite de la casilla 2
   add HL, BC     ; Puntero al sprite de la casilla 3
   ld E, (HL)
   inc HL
   ld D, (HL)
   push DE        ; Guardamos el sprite de la casilla 3


   ; Pintamos las tres casillas del suelo sacando los punteros de la pila.
   pop HL         ; El sprite de la casilla 3 en HL
   ld DE, DOBLE_BUFFER+7*28*2 ; Inicio de la tercera casilla
   call Copia1Casilla
   pop HL         ; El sprite de la casilla 2 en HL
   ld DE, DOBLE_BUFFER+7*28 ; Inicio de la segunda casilla
   call Copia1Casilla
   pop HL         ; El sprite de la casilla 1 en HL
   ld DE, DOBLE_BUFFER  ; Inicio de la segunda casilla
   call Copia1Casilla

   ; Paso 2: pintar con mascara el vehiculo en DOBLE_BUFFER
   pop BC
   ld A, (BC)     ; BC es el puntero al sprite
   ld L, A
   inc BC
   ld A, (BC)
   ld H, A        ; HL = origen del sprite
   ld A, (OFFSET_ANIM_ACTUAL) ; Pintar con el desplazamiento actual
   call Copia2CasillasMaskOffsetVert  ; HL -> DOBLE_BUFFER

   ; Paso 3: volcar DOBLE_BUFFER en pantalla
   ; Obtener la posicion en memoria de video de la primera casilla del vehiculo
   ld HL, POS_CASILLAS  ; Lista de posiciones de memoria de video de las casillas
   ld D, 0
   ld E, (IX+0)   ; Casilla ocupada por el coche
   ; Si vamos hacia arriba, el buffer empieza en casilla - 6
   ld A, (DIR_ANIM)
   cp DIR_ARRIBA
   jp NZ, AnimacionVehiculoMovimiento_2CasillasVuelcaAbajo
   ld A, E
   sub 6
   ld E, A
AnimacionVehiculoMovimiento_2CasillasVuelcaAbajo:
   add HL, DE
   add HL, DE     ; Posicion de memoria de video de la casilla del coche
   ld E, (HL)
   inc HL
   ld D, (HL)
   ex DE, HL      ; HL = memoria de video de la casilla a pintar
   ld DE, DOBLE_BUFFER  ; Origen del sprite
   call VSync     ; Ojo, esperamos al retrazo de la pantalla
   ld A, 28*3     ; 3 casillas de alto
   call PintaBloque14

   ; Incrementamos el offset actual si no hemos llegado ya al final
   ; o lo reseteamos en caso contrario
   ; Primero guardamos la direccion actual en E para comprobarla despues
   ld A, (DIR_ANIM)
   ld E, A 
   call ActualizaOffsetAnimacion  

   ; Si ya hemos terminado la animacion, actualizamos
   ; la posicion del vehiculo y la matriz del tablero.
   ld A, (DIR_ANIM)
   cp DIR_STOP    ; Fin?
   ret NZ         ; No ha terminado la animacion, salimos
   ; Seguimos por aqui porque DIR_ANIM es DIR_STOP y 
   ; la animacion ya ha terminado.
   ; En E tenemos la direccion en la que iba el vehiculo 
   ; antes de que la actualizara ActualizaOffsetAnimacion
   ; Si vamos hacia arriba, decrementamos
   ld A, E
   cp DIR_ARRIBA
   jp Z, AnimacionVehiculoMovimiento_2CasillasVerticalDecrementa
   ld A, (IX+0)   ; Actualizamos la posicion del vehiculo (derecha = incrementa)
   add A, 6 
   ld (IX+0), A 
   call ActualizaMatrizTablero
   ld A, (POS_CURSOR)   ; Actualizamos la posicion del cursor
   add A, 6
   ld (POS_CURSOR), A
   ret
AnimacionVehiculoMovimiento_2CasillasVerticalDecrementa:
   ld A, (IX+0)   ; Actualizamos la posicion del vehiculo (izquierda = decrementa)
   sub 6 
   ld (IX+0), A 
   call ActualizaMatrizTablero
   ld A, (POS_CURSOR)   ; Actualizamos la posicion del cursor
   sub 6
   ld (POS_CURSOR), A
   ret

AnimacionVehiculoMovimiento_Fin:
   ; Incrementamos el contador de frames y salimos
   inc A
   ld (FRAME_CONT), A
   ret


;**********************************************************
; Incrementa el offset de animacion si todavia no hemos
; llegado al final del movimiento. En caso contrario,
; reseteamos los flags.
; A = 0 si fin de animacion
;**********************************************************
ActualizaOffsetAnimacion:
   ld A, (OFFSET_ANIM_FINAL)
   ld B, A
   ld A, (OFFSET_ANIM_ACTUAL) 
   cp B
   jr Z, ActualizaOffsetAnimacion_FinAnimacion
   ; Sigue el movimiento, incrementamos o decrementamos el offset
   ; Si OFF_SET_ANIM_FINAL < OFFSET_ANIM_ACTUAL, decrementamos (izquierda, arriba)
   ; Si OFF_SET_ANIM_FINAL > OFFSET_ANIM_ACTUAL, incrementamos (derecha, abajo)
   jr C, ActualizaOffsetAnimacion_Incrementa
   dec A 
   ld (OFFSET_ANIM_ACTUAL), A
   ; En los desplazamientos verticales, decrementamos 4
   ld A, (DIR_ANIM)
   cp DIR_DERECHA
   ret Z
   cp DIR_IZQUIERDA
   ret Z
   ld A, (OFFSET_ANIM_ACTUAL)
   sub 3
   ld (OFFSET_ANIM_ACTUAL), A
   ret
ActualizaOffsetAnimacion_Incrementa:
   inc A
   ld (OFFSET_ANIM_ACTUAL), A
   ; En los desplazamientos verticales, incrementamos 4
   ld A, (DIR_ANIM)
   cp DIR_DERECHA
   ret Z
   cp DIR_IZQUIERDA
   ret Z
   ld A, (OFFSET_ANIM_ACTUAL)
   add A, 3
   ld (OFFSET_ANIM_ACTUAL), A
   ret
ActualizaOffsetAnimacion_FinAnimacion:
   ; Movimiento terminado, fin de la animacion
   ld A, DIR_STOP
   ld (DIR_ANIM), A 
   ld A, 0
   ld (OFFSET_ANIM_ACTUAL), A
   ld (OFFSET_ANIM_FINAL), A
   ret