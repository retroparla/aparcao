; Copia los datos del nivel indicado en HL
; a la estructura NIVEL_ACTUAL. Ademas busca el
; sprite de cada coche y lo incluye en esa estructura.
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


; Repinta el nivel actual (solo los vehiculos, no el fondo)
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


; Cuadrado de seleccion de 1 casilla
; a partir de la posicion en HL
Seleccion1x1:
   ; UL
   push HL
   ld DE, Selec_0
   call PintaBloque2x4
   ; UR
   pop HL
   push HL
   ld DE, 6       ; x + 6 bytes
   add HL, DE
   ld DE, Selec_1
   call PintaBloque2x4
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
   call PintaBloque2x4
   ; LR
   pop HL
   ld DE, 6       ; x + 6 bytes
   add HL, DE
   ld DE, Selec_3
   call PintaBloque2x4
   ret

; Cuadrado de seleccion de 2 casillas
; verticales a partir de la posicion en HL
Seleccion2V:
   ; UL
   push HL
   ld DE, Selec_0
   call PintaBloque2x4
   ; UR
   pop HL
   push HL
   ld DE, 6       ; x + 6 bytes
   add HL, DE
   ld DE, Selec_1
   call PintaBloque2x4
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
   call PintaBloque2x4
   ; LR
   pop HL
   ld DE, 6       ; x + 6 bytes
   add HL, DE
   ld DE, Selec_3
   call PintaBloque2x4
   ret

; Cuadrado de seleccion de 2 casillas
; horizontales a partir de la posicion en HL
Seleccion2H:
   ; UL
   push HL
   ld DE, Selec_0
   call PintaBloque2x4
   ; UR
   pop HL
   push HL
   ld DE, 13       ; x + 13 bytes
   add HL, DE
   ld DE, Selec_1
   call PintaBloque2x4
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
   call PintaBloque2x4
   ; LR
   pop HL
   ld DE, 13       ; x + 13 bytes
   add HL, DE
   ld DE, Selec_3
   call PintaBloque2x4
   ret

; Cuadrado de seleccion de 3 casillas
; verticales a partir de la posicion en HL
Seleccion3V:
   ; UL
   push HL
   ld DE, Selec_0
   call PintaBloque2x4
   ; UR
   pop HL
   push HL
   ld DE, 6       ; x + 6 bytes
   add HL, DE
   ld DE, Selec_1
   call PintaBloque2x4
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
   call PintaBloque2x4
   ; LR
   pop HL
   ld DE, 6       ; x + 6 bytes
   add HL, DE
   ld DE, Selec_3
   call PintaBloque2x4
   ret

; Cuadrado de seleccion de 3 casillas
; horizontales a partir de la posicion en HL
Seleccion3H:
   ; UL
   push HL
   ld DE, Selec_0
   call PintaBloque2x4
   ; UR
   pop HL
   push HL
   ld DE, 20       ; x + 20 bytes
   add HL, DE
   ld DE, Selec_1
   call PintaBloque2x4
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
   call PintaBloque2x4
   ; LR
   pop HL
   ld DE, 20       ; x + 20 bytes
   add HL, DE
   ld DE, Selec_3
   call PintaBloque2x4
   ret


; Pinta las casillas del tablero en dos colores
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

; Pinta el borde del tablero en rojo y blanco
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