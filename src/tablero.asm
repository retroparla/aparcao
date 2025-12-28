;***********************************************************
; Copia los datos del nivel indicado en HL
; a la estructura NIVEL_ACTUAL. Ademas busca el
; sprite de cada coche y lo incluye en esa estructura.
;***********************************************************
InicializaNivel:
   ld A, (HL)     ; Numero de nivel
   ld (NIVEL_ACTUAL), A    ; Copiado
   inc HL         ; HL -> Numero de coches
   ld A, (HL)     ; Numero de coches
   ld (NIVEL_ACTUAL+1), A  ; Copiado
   inc HL         ; HL -> Posicion primer coche
   ld IX, NIVEL_ACTUAL+2   ; Puntero a los datos del primer coche
InicializaNivel_Bucle:
   cp 0           ; A es el contador de los coches del nivel
   ret Z          ; Todos los coches copiados, terminamos
   ld B, (HL)     ; B = posicion del coche
   ld (IX+0), B   ; Copiado en NIVEL_ACTUAL
   inc HL         ; HL -> orientacion del coche
   ld B, (HL)     ; La guardamos en B para buscar luego el sprite
   ld (IX+1), B   ; Copiado en NIVEL_ACTUAL
   inc HL         ; HL -> tipo de coche
   ld C, (HL)     ; C = tipo de coche
   ld (IX+2), C   ; Copiado en NIVEL_ACTUAL
   inc HL         ; HL -> siguiente coche
   push HL        ; Guardamos el puntero porque lo vamos a machacar ahora
   ; Buscamos el sprite correspondiente a este
   ; vehiculo segun el tipo de coche y su orientacion
   ; y lo incluimos en la estructura de NIVEL_ACTUAL
   dec B          ; B = 0 (horizontal) o 1 (vertical)
   jr Z, InicializaNivel_Vertical           ; B era 1?   
   ld HL, SPRITES_HORIZONTALES   ; Usamos el tileset de los sprites horizontales
   jr InicializaNivel_BuscaSprite
InicializaNivel_Vertical:
   ld HL, SPRITES_VERTICALES     ; Usamos el tileset de los sprites verticales
InicializaNivel_BuscaSprite:
   ; Sumamos el tipo de vehiculo (x2) al tileset
   ld B, 0
   add HL, BC
   add HL, BC
   ld B, (HL)     ; LSB de la direccion del sprite
   ld (IX+3), B   ; Copiado en NIVEL_ACTUAL
   inc HL
   ld B, (HL)     ; MSB de la direccion del sprite
   ld (IX+4), B   ; Copiado en NIVEL_ACTUAL
   dec A          ; Decrementa el contador de coches
   pop HL         ; Recupera el puntero a la definicion del nivel
   ld BC, 5       ; Incrementamos IX en 5 bytes
   add IX, BC     ; para que apunte al siguiente coche de NIVEL_ACTUAL
   jp InicializaNivel_Bucle


;***********************************************************
; Repinta el nivel actual (solo los vehiculos, no el fondo)
;***********************************************************
PintaVehiculos:
   ld A, (NIVEL_ACTUAL+1)     ; A = contador del numero de coches
   ld IX, NIVEL_ACTUAL+2      ; IX = datos del primer coche
PintaVehiculos_Bucle:
   cp 0           ; A = 0?
   ret Z          ; Todos los coches copiados, terminamos
   ; Para pintar cada coche necesitamos:
   ; HL: memoria de video de la casilla donde pintarlo
   ; DE: direccion de memoria del sprite del coche
   ; Segun la orientacion y el tipo, llamar a PintaCoche[2|3][H|V]

   ; Obtener la posicion en memoria de video de la casilla a pintar
   ld HL, POS_CASILLAS  ; Lista de posiciones de memoria de video de las casillas
   ld D, 0
   ld E, (IX+0)   ; Casilla ocupada por el coche
   add HL, DE
   add HL, DE     ; Posicion de memoria de video de la casilla del coche
   ld E, (HL)
   inc HL
   ld D, (HL)
   ex DE, HL      ; HL = memoria de video de la casilla a pintar
   ; Obtener la direccion del sprite del coche
   ld E, (IX+3)
   ld D, (IX+4)
   push AF        ; Guardamos el contador de coches

   ; Vertical u horizontal?
   ld A, (IX+1)
   cp 0           ; Si B = 0, horizontal
   jr Z, PintaVehiculos_Horizontal
   ld A, (IX+2)   ; Tipo de coche: 1-12 dos casillas, 13-16 tres casillas
   cp 13
   jp C, PintaVehiculos_Vertical2Casillas
   ld A, 84       ; Lineas del sprite
   call PintaBloque14Mask
   jp PintaVehiculos_SiguienteCoche
PintaVehiculos_Vertical2Casillas:
   ld A, 56       ; Lineas del sprite
   call PintaBloque14Mask
   jp PintaVehiculos_SiguienteCoche

PintaVehiculos_Horizontal:
   ld A, (IX+2)   ; Tipo de coche: 1-12 dos casillas, 13-16 tres casillas
   cp 13
   jp C, PintaVehiculos_Horizontal2Casillas
   ld A, 28
   call PintaBloque42Mask
   jp PintaVehiculos_SiguienteCoche
PintaVehiculos_Horizontal2Casillas:
   ld A, 28
   call PintaBloque28Mask

PintaVehiculos_SiguienteCoche:
   pop AF         ; Recuperamos el contador
   dec A
   ld BC, 5       ; Incrementamos IX en 5 bytes
   add IX, BC     ; para que apunte al siguiente coche de NIVEL_ACTUAL
   jp PintaVehiculos_Bucle


;***********************************************************
; Pinta las casillas del tablero en dos colores
;***********************************************************
PintaTablero:
      ld B, 36       ; Numero de casillas del tablero
      ld HL, POS_CASILLAS  ; Posicion de video de las casillas
      ld DE, COLOR_CASILLAS   ; Colores de las casillas
PintaTablero_Bucle:
      push BC        ; Guarda el contador de casillas
      ld A, (DE)     ; Traemos de memoria el sprite de la casilla
      ld C, A
      inc DE
      ld A, (DE)
      inc DE
      push DE        ; Guarda el puntero a los colores++
      ld E, C
      ld D, A        ; Prepara DE para PintaBloque14
      ld C, (HL)     ; Traemos de memoria la posicion en pantalla de la casilla
      inc HL
      ld B, (HL)
      inc HL
      push HL        ; Guarda el puntero a las casillas++
      ld L, C
      ld H, B        ; Prepara HL para PintaBloque14
      ld A, 28       ; Alto del sprite de las casillas
      call PintaBloque14   ; HL dest video, DE origen sprite, A alto
      pop HL
      pop DE
      pop BC
      djnz PintaTablero_Bucle
      ret

;***********************************************************
; Pinta el borde del tablero en rojo y blanco
;***********************************************************
PintaBordillo:
      ld HL, #E053
      ld B, 11
PintaBordillo_Superior:
      push BC
      ld DE, Bordillo_1
      push HL
      call PintaBloque2x4
      pop HL
      inc HL
      ld DE, Bordillo_1
      push HL
      call PintaBloque2x4
      pop HL
      inc HL
      ld DE, Bordillo_0
      push HL
      call PintaBloque2x4
      pop HL
      inc HL
      ld DE, Bordillo_0
      push HL
      call PintaBloque2x4
      pop HL
      inc HL
      pop BC
      djnz PintaBordillo_Superior

      ld HL, #C733
      ld B, 11
PintaBordillo_Inferior:
      push BC
      ld DE, Bordillo_0
      push HL
      call PintaBloque2x4
      pop HL
      inc HL
      ld DE, Bordillo_0
      push HL
      call PintaBloque2x4
      pop HL
      inc HL
      ld DE, Bordillo_1
      push HL
      call PintaBloque2x4
      pop HL
      inc HL
      ld DE, Bordillo_1
      push HL
      call PintaBloque2x4
      pop HL
      inc HL
      pop BC
      djnz PintaBordillo_Inferior

      ld HL, #C0A3
      ld DE, Bordillo_1
      push HL
      call PintaBloque2x4
      pop HL
      ld B, 10
PintaBordillo_Izquierdo:
      push BC
      ld DE, #2000
      add HL, DE
      ld DE, Bordillo_0
      push HL
      call PintaBloque2x4
      pop HL
      ld DE, #E050
      add HL, DE
      ld DE, Bordillo_0
      push HL
      call PintaBloque2x4
      pop HL
      ld DE, #2000
      add HL, DE
      ld DE, Bordillo_1
      push HL
      call PintaBloque2x4
      pop HL
      ld DE, #E050
      add HL, DE
      ld DE, Bordillo_1
      push HL
      call PintaBloque2x4
      pop HL
      pop BC
      djnz PintaBordillo_Izquierdo
      ld DE, #2000
      add HL, DE
      ld DE, Bordillo_0
      call PintaBloque2x4

      ld HL, #C0CE
      ld DE, Bordillo_0
      push HL
      call PintaBloque2x4
      pop HL
      ld B, 3
PintaBordillo_Derecho1:
      push BC
      ld DE, #2000
      add HL, DE
      ld DE, Bordillo_1
      push HL
      call PintaBloque2x4
      pop HL
      ld DE, #E050
      add HL, DE
      ld DE, Bordillo_1
      push HL
      call PintaBloque2x4
      pop HL
      ld DE, #2000
      add HL, DE
      ld DE, Bordillo_0
      push HL
      call PintaBloque2x4
      pop HL
      ld DE, #E050
      add HL, DE
      ld DE, Bordillo_0
      push HL
      call PintaBloque2x4
      pop HL
      pop BC
      djnz PintaBordillo_Derecho1
      ld DE, #2000
      add HL, DE
      ld DE, Bordillo_1
      call PintaBloque2x4
      
      ld HL, #E3EE
      ld B, 5
PintaBordillo_Derecho2:
      push BC
      ld DE, Bordillo_1
      push HL
      call PintaBloque2x4
      pop HL
      ld DE, #E050
      add HL, DE
      ld DE, Bordillo_1
      push HL
      call PintaBloque2x4
      pop HL
      ld DE, #2000
      add HL, DE
      ld DE, Bordillo_0
      push HL
      call PintaBloque2x4
      pop HL
      ld DE, #E050
      add HL, DE
      ld DE, Bordillo_0
      push HL
      call PintaBloque2x4
      pop HL
      ld DE, #2000
      add HL, DE
      pop BC
      djnz PintaBordillo_Derecho2
      ld DE, Bordillo_1
      call PintaBloque2x4
      ret

;***********************************************************
; Repinta la casilla REPINTA_CASILLA porque el cursor ha salido
; de ella. Si estaba ocupada por un vehiculo, lo repinta completamente.
;***********************************************************
RepintaCasilla:   
   call VSync     ; Esperamos al inicio del refresco para evitar parpadeos
   ; Comprueba en TABLERO si la casilla esta ocupada por un vehiculo.
   ; En ese caso, lo repintamos entero usando la captura en COPIA_VEHICULO
   ld A, (REPINTA_CASILLA)
   ld HL, TABLERO
   ld B, 0
   ld C, A
   add HL, BC
   ld A, (HL)
   cp 0           ; Casilla vacia? 
   jp Z, RepintaCasilla_Vacia
   call RestauraVehiculo   ; Casilla ocupada, restauramos sprite
   ret
RepintaCasilla_Vacia:
   ; Pintamos el fondo de la casilla con su color
   ld A, (REPINTA_CASILLA)
   ld B, 0
   ld C, A
   ld HL, COLOR_CASILLAS
   add HL, BC
   add HL, BC
   ld E, (HL)
   inc HL
   ld D, (HL)     ; Sprite del color 
   ld HL, POS_CASILLAS
   add HL, BC
   add HL, BC
   ld C, (HL)
   inc HL
   ld B, (HL)
   ld H, B
   ld L, C        ; Posicion de la casilla en memoria de video
   ld A, 28       ; Alto del sprite de las casillas
   call PintaBloque14   ; HL dest video, DE origen sprite, A alto
   ret

;***********************************************************
; Restaura la captura de pantalla almacenada en COPIA_VEHICULO
; a partir de los datos del vehiculo en RESTAURA_VEHICULO
;***********************************************************
RestauraVehiculo:
   ; El cursor estaba sobre un coche y ha salido de el. Restauramos el sprite
   ; del coche usando la captura en COPIA_VEHICULO para borra las marcas de seleccion.
   ld DE, DOBLE_BUFFER
   ld IX, RESTAURA_VEHICULO
   ld L, (IX+0)   ; Posicion en memoria de video
   ld H, (IX+1)   
   ld A, (IX+3)   ; Orientacion: 0 horizontal, 1 vertical
   cp 1
   jp Z, RestauraVehiculo_VehiculoVertical
   ld A, (IX+2)   ; Anchura de la captura (coches horizontales)
   cp 28 
   jp Z, RestauraVehiculo_Horizontal2
   call PintaBloque42   ; Vehiculo de 3 casillas
   ret
RestauraVehiculo_Horizontal2:
   call PintaBloque28   ; Vehiculo de 2 casillas
   ret
RestauraVehiculo_VehiculoVertical:
   ld A, (IX+2)   ; Altura o anchura de la captura
   call PintaBloque14
   ret   


;***********************************************************
; Actualiza el estado de la matriz TABLERO a partir de los 
; datos en NIVEL_ACTUAL: 0 si la casilla esta vacia o 
; 1-16 indicando el coche que ocupa cada casilla
;***********************************************************
ActualizaMatrizTablero:
   ; Reseteamos todo el tablero
   ld B, 36
   ld HL, TABLERO
ActualizaMatrizTablero_Reset:
   ld (HL), 0
   inc HL
   djnz ActualizaMatrizTablero_Reset 
   ld IY, NIVEL_ACTUAL+2   ; Primer coche del nivel
   ld HL, NIVEL_ACTUAL+1   ; Numero de coches del nivel
   ld B, (HL)              ; B = Numero de coches del nivel
   ld C, 0                 ; Indice sobre el numero de coches (1..16)
ActualizaMatrizTablero_Bucle:
   inc C             ; Siguiente coche
   ld D, 0
   ld E, (IY+0)      ; Posicion del coche
   ld HL, TABLERO
   add HL, DE        ; HL -> TABLERO[pos]
   ld (HL), C       ; TABLERO[pos] = indice coche
   ; Comprabamos la longitud del coche y su orientacion
   ; para rellenar tambien las otras casillas de TABLERO
   ld A, (IY+2)      ; Tipo de coche: 1-12 dos casillas, 13-16 tres casillas
   cp 13
   jp C, ActualizaMatrizTablero_2Casillas
   ; Vehiculos de 3 casillas
   ld A, (IY+1)      ; Orientacion del coche
   cp 0
   jp Z, ActualizaMatrizTablero_3Horizontal
   ; Vehiculos de 3 casillas en vertical
   ; Marcamos tambien las casillas TABLERO[pos+6] y TABLERO[pos+12]
   ld DE, 6
   add HL, DE
   ld (HL), C
   add HL, DE
   ld (HL), C
   jp ActualizaMatrizTablero_SiguienteVehiculo
ActualizaMatrizTablero_3Horizontal:
   ; Vehiculos de 3 casillas en horizontal
   ; Marcamos tambien las casillas TABLERO[pos+1] y TABLERO[pos+2]
   inc HL
   ld (HL), C
   inc HL
   ld (HL), C
   jp ActualizaMatrizTablero_SiguienteVehiculo
ActualizaMatrizTablero_2Casillas:
   ; Vehiculos de 2 casillas
   ld A, (IY+1)      ; Orientacion del coche
   cp 0
   jp Z, ActualizaMatrizTablero_2Horizontal
   ; Vehiculos de 2 casillas en vertical
   ; Marcamos tambien la casilla TABLERO[pos+6]
   ld DE, 6
   add HL, DE
   ld (HL), C
   jp ActualizaMatrizTablero_SiguienteVehiculo
ActualizaMatrizTablero_2Horizontal:
   ; Vehiculos de 2 casillas en horizontal
   ; Marcamos tambien la casilla TABLERO[pos+1]
   inc HL
   ld (HL), C
ActualizaMatrizTablero_SiguienteVehiculo:
   ld DE, 5          ; Incrementamos IY en 5 bytes
   add IY, DE        ; para que apunte al siguiente coche de NIVEL_ACTUAL
   ld A, C           ; Indice sobre el array de coches
   cp B              ; Quedan coches?
   jp NZ, ActualizaMatrizTablero_Bucle
   ret


; ***********************************************************
; Pinta el vehiculo numero A del NIVEL_ACTUAL
; ***********************************************************
PintaVehiculo:
   ld IX, NIVEL_ACTUAL+2      ; IX = datos del coche 1
   ; Avanzamos IX hasta los datos del coche A.
   ; Ojo que A va de 1 a 16 (el 0 lo usamos para indicar
   ; casillas vacias en el tablero)
PintaVehiculo_AvanzaPuntero:
   dec A          
   ld BC, 5
   jp Z, PintaVehiculo_Inicio
   add IX, BC     ; IX = IX + (5*A)
   jp PintaVehiculo_AvanzaPuntero
PintaVehiculo_Inicio:
   ; Para pintar cada coche necesitamos:
   ; HL: memoria de video de la casilla donde pintarlo
   ; DE: direccion de memoria del sprite del coche
   ; Segun la orientacion y el tipo, llamar a PintaCoche[2|3][H|V]

   ; Obtener la posicion en memoria de video de la casilla a pintar
   ld HL, POS_CASILLAS  ; Lista de posiciones de memoria de video de las casillas
   ld D, 0
   ld E, (IX+0)   ; Casilla ocupada por el coche
   add HL, DE
   add HL, DE     ; Posicion de memoria de video de la casilla del coche
   ld E, (HL)
   inc HL
   ld D, (HL)
   ex DE, HL      ; HL = memoria de video de la casilla a pintar
   ; Obtener la direccion del sprite del coche
   ld E, (IX+3)
   ld D, (IX+4)

   ; Vertical u horizontal?
   ld A, (IX+1)
   cp 0           ; Si B = 0, horizontal
   jr Z, PintaVehiculo_Horizontal
   ld A, (IX+2)   ; Tipo de coche: 1-12 dos casillas, 13-16 tres casillas
   cp 13
   jp C, PintaVehiculo_Vertical2Casillas
   ld A, 84       ; Lineas del sprite
   call PintaBloque14Mask
   ret
PintaVehiculo_Vertical2Casillas:
   ld A, 56       ; Lineas del sprite
   call PintaBloque14Mask
   ret
PintaVehiculo_Horizontal:
   ld A, (IX+2)   ; Tipo de coche: 1-12 dos casillas, 13-16 tres casillas
   cp 13
   jp C, PintaVehiculo_Horizontal2Casillas
   ld A, 28
   call PintaBloque42Mask
   ret
PintaVehiculo_Horizontal2Casillas:
   ld A, 28
   call PintaBloque28Mask
   ret


; Pinta el numero del nivel actual, almacenado
; en NIVEL_ACTUAL+0 en BCD
PintaNumeroNivel:
   ld A, (NIVEL_ACTUAL)
   ; Primer digito
   and %11110000              ; Nos quedamos solo con los 4 bits mas significativos
   srl A                      ; 3 desplazamientos a la derecha
   srl A                      ; para usar usar este numero como indice
   srl A                      ; en el array de graficos de los digitos
   ld B, 0                    
   ld C, A
   ld IY, FuenteMinitileset   ; Inicio del array de punteros a los graficos de los numeros
   add IY, BC                 ; Avanzamos hasta el numero que representa 
   ld E, (IY+0)               ; Cargamos la direccion de ese numero en DE
   ld D, (IY+1)
   ld HL, #C6E0 + 50 + 22
   ld BC, #7FC ; #800-ancho
   ld A, 8
   ld (COPIA_ALTO), A
   ld A, 4    ; Ancho
   ld (COPIA_ANCHO), A
   call PintaBloqueMask
   ; Segundo digito
   ld A, (NIVEL_ACTUAL)
   and %00001111              ; Nos quedamos solo con los cuatro bits menos significativos
   sla A                      ; Multiplicamos por dos para usar las
   ld B, 0                    ; unidades como indice en el array 
   ld C, A                    ; de punteros a los graficos de los numeros 
   ld IY, FuenteMinitileset   ; Inicio del array de punteros a los graficos de los numeros
   add IY, BC                 ; Avanzamos hasta el numero que representa 
   ld E, (IY+0)               ; Cargamos la direccion de ese numero en DE
   ld D, (IY+1)
   ld HL, #C6E0 + 50 + 26
   ld BC, #7FC ; #800-ancho
   ld A, 8
   ld (COPIA_ALTO), A
   ld A, 4    ; Ancho
   ld (COPIA_ANCHO), A
   call PintaBloqueMask
   ret