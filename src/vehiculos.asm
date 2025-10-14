;***********************************************************
; Comprobamos si el vehiculo puede moverse hacia la derecha.
; En VEHICULO_SELECCIONADO_PTR apuntamos al vehiculo que vamos a mover.
; Conociendo su posicion y longitud, miramos si la casilla 
; adyacente por la derecha esta vacia.
;***********************************************************
MueveVehiculoDerecha:
   ld A, (VEHICULO_SELECCIONADO_PTR)   ; IX = Datos del vehiculo seleccionado
   ld IXL, A   
   ld A, (VEHICULO_SELECCIONADO_PTR+1)
   ld IXH, A
   ; (IX+0): posicion
   ; (IX+1): orientacion (0 horizontal, 1 vertical)
   ; (IX+2): tipo (1-12 dos casillas, 13-16 tres casillas)
   ; Si el vehiculo esta en posicion vertical, no podemos moverlo aqui
   ld A, (IX+1)
   cp 1  ; Vertical?
   ret Z ; Fin
   ld A, (IX+2)   ; Tipo de vehiculo (1-16)
   cp 13          ; Vehiculo de dos o tres casillas?
   jp C, MueveVehiculoDerecha_Vehiculo2Casillas
   ; Antes de mirar si la casilla a la derecha del vehiculo esta vacia,
   ; comprobamos que el vehiculo no este ya en el borde derecho.
   ; Para los vehiculos de 3 casillas esto se cumple si estan
   ; en las posiciones 3, 9, 15, 21, 27 o 33.
   ld A, (IX+0)   ; Casilla ocupada por el vehiculo (parte posterior)
   cp 3
   ret Z 
   cp 9
   ret Z 
   cp 15
   ret Z 
   cp 21
   ret Z 
   cp 27
   ret Z 
   cp 33
   ret Z 
   ; Comprobamos ahora la casilla frente al vehiculo (IX+0)+3
   ld B, 0
   ld C, 3
   add A, C       ; A (posicion del coche) + 3
   ld C, A
   ld HL, TABLERO
   add HL, BC
   ld A, (HL)
   cp 0
   ret NZ         ; La casilla esta ocupada, no podemos mover el vehiculo. Fin.

   ;;;;; TEST ;;;;;;
   ld A, COLOR_BRIGHT_GREEN
   call ColorBorde

   ; Iniciamos la animacion de movimiento hacia la derecha, 1 casilla = 7 bytes
   ld A, DIR_DERECHA
   ld (DIR_ANIM), A
   ld A, 0
   ld (OFFSET_ANIM_ACTUAL), A 
   ld A, 7
   ld (OFFSET_ANIM_FINAL), A
   ret

MueveVehiculoDerecha_Vehiculo2Casillas:
   ; Antes de mirar si la casilla a la derecha del vehiculo esta vacia,
   ; comprobamos que el vehiculo no este ya en el borde derecho.
   ; Para los vehiculos de 2 casillas esto se cumple si estan
   ; en las posiciones 4, 10, 16, 22, 28 o 34.
   ld A, (IX+0)   ; Casilla ocupada por el vehiculo (parte posterior)
   cp 4
   ret Z 
   cp 10
   ret Z 
   cp 16
   ret Z 
   cp 22
   ret Z 
   cp 28
   ret Z 
   cp 34
   ret Z 
   ; Comprobamos ahora la casilla frente al vehiculo (IX+0)+2
   ld B, 0
   ld C, 2
   add A, C       ; A (posicion del coche) + 2
   ld C, A
   ld HL, TABLERO
   add HL, BC
   ld A, (HL)
   cp 0
   ret NZ         ; La casilla esta ocupada, no podemos mover el vehiculo. Fin.

   ;;;;; TEST ;;;;;;
   ld A, COLOR_BRIGHT_GREEN
   call ColorBorde
   
   ; Iniciamos la animacion de movimiento hacia la derecha, 1 casilla = 7 bytes
   ld A, DIR_DERECHA
   ld (DIR_ANIM), A
   ld A, 0
   ld (OFFSET_ANIM_ACTUAL), A 
   ld A, 7 
   ld (OFFSET_ANIM_FINAL), A
   ret


;***********************************************************
; Comprobamos si el vehiculo puede moverse hacia la izquierda
; En VEHICULO_SELECCIONADO_PTR apuntamos al vehiculo que vamos a mover.
; Conociendo su posicion y longitud, miramos si la casilla 
; adyacente por la izquierda esta vacia.
;***********************************************************
MueveVehiculoIzquierda:
   ld A, (VEHICULO_SELECCIONADO_PTR)   ; IX = Datos del vehiculo seleccionado
   ld IXL, A   
   ld A, (VEHICULO_SELECCIONADO_PTR+1)
   ld IXH, A
   ; (IX+0): posicion
   ; (IX+1): orientacion (0 horizontal, 1 vertical)
   ; (IX+2): tipo (1-12 dos casillas, 13-16 tres casillas)
   ; Si el vehiculo esta en posicion vertical, no podemos moverlo aqui
   ld A, (IX+1)
   cp 1  ; Vertical?
   ret Z ; Fin
   ; En este caso no es necesario saber si el vehiculo es corto o largo,
   ; ya que su posicion es la casilla que ocupa la parte trasera 
   ; (todos los vehiculos horizontales miran a la derecha).
   ; Antes de mirar si la casilla a la izquierda del vehiculo esta vacia,
   ; comprobamos que el vehiculo no este ya en el borde izquierdo.
   ; Esto se cumple si el vehiculo esta en las posiciones 0, 6, 12, 18, 24 o 30.
   ld A, (IX+0)   ; Casilla ocupada por el vehiculo (parte posterior)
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
   ; Comprobamos ahora la casilla tras el vehiculo (IX+0)-1
   ld B, 0
   dec A       ; A (posicion del coche) -1
   ld C, A
   ld HL, TABLERO
   add HL, BC
   ld A, (HL)
   cp 0
   ret NZ         ; La casilla esta ocupada, no podemos mover el vehiculo. Fin.

   ;;;;; TEST ;;;;;;
   ld A, COLOR_BRIGHT_YELLOW
   call ColorBorde

   ; Iniciamos la animacion de movimiento hacia la izquierda, 1 casilla = 7 bytes
   ld A, DIR_IZQUIERDA
   ld (DIR_ANIM), A
   ld A, 0
   ld (OFFSET_ANIM_ACTUAL), A 
   ld A, 7 
   ld (OFFSET_ANIM_FINAL), A
   
   ret


;***********************************************************
; Comprobamos si el vehiculo puede moverse hacia arriba
; En VEHICULO_SELECCIONADO_PTR apuntamos al vehiculo que vamos a mover.
; Conociendo su posicion y longitud, miramos si la casilla 
; adyacente por arriba esta vacia.
;***********************************************************
MueveVehiculoArriba:

   ld A, (VEHICULO_SELECCIONADO_PTR)   ; IX = Datos del vehiculo seleccionado
   ld IXL, A   
   ld A, (VEHICULO_SELECCIONADO_PTR+1)
   ld IXH, A
   ; (IX+0): posicion
   ; (IX+1): orientacion (0 horizontal, 1 vertical)
   ; (IX+2): tipo (1-12 dos casillas, 13-16 tres casillas)
   ; Si el vehiculo esta en posicion horizontal, no podemos moverlo aqui
   ld A, (IX+1)
   cp 0  ; Horizontal?
   ret Z ; Fin
   ; En este caso no es necesario saber si el vehiculo es corto o largo,
   ; ya que su posicion es la casilla que ocupa la parte trasera 
   ; (todos los vehiculos verticales miran hacia abajo).
   ; Antes de mirar si la casilla por encima del vehiculo esta vacia,
   ; comprobamos que el vehiculo no este ya en el borde superior.
   ; Esto se cumple si el vehiculo esta en las posiciones 0, 1, 2, 3, 4 o 5.
   ld A, (IX+0)   ; Casilla ocupada por el vehiculo (parte posterior)
   cp 6
   ret C    ; Carry si A < 6
   cp 0
   ; Comprobamos ahora la casilla sobre el vehiculo (IX+0)-6
   ld B, 0
   ld C, 6
   sub C
   ld C, A
   ld HL, TABLERO
   add HL, BC
   ld A, (HL)
   cp 0
   ret NZ         ; La casilla esta ocupada, no podemos mover el vehiculo. Fin.

   ;;;;; TEST ;;;;;;
   ld A, COLOR_BRIGHT_RED
   call ColorBorde

   ; Iniciamos la animacion de movimiento hacia arriba, 1 casilla = 28 lineas
   ld A, DIR_ARRIBA
   ld (DIR_ANIM), A
   ld A, 0
   ld (OFFSET_ANIM_ACTUAL), A 
   ld A, 28 
   ld (OFFSET_ANIM_FINAL), A
   
   ret


;***********************************************************
; Comprobamos si el vehiculo puede moverse hacia abajo
; En VEHICULO_SELECCIONADO_PTR apuntamos al vehiculo que vamos a mover.
; Conociendo su posicion y longitud, miramos si la casilla 
; adyacente por abajo esta vacia.
;***********************************************************
MueveVehiculoAbajo:
   ld A, (VEHICULO_SELECCIONADO_PTR)   ; IX = Datos del vehiculo seleccionado
   ld IXL, A   
   ld A, (VEHICULO_SELECCIONADO_PTR+1)
   ld IXH, A
   ; (IX+0): posicion
   ; (IX+1): orientacion (0 horizontal, 1 vertical)
   ; (IX+2): tipo (1-12 dos casillas, 13-16 tres casillas)
   ; Si el vehiculo esta en posicion horizontal, no podemos moverlo aqui
   ld A, (IX+1)
   cp 0  ; Horizontal?
   ret Z ; Fin
   ld A, (IX+2)   ; Tipo de vehiculo (1-16)
   cp 13          ; Vehiculo de dos o tres casillas?
   jp C, MueveVehiculoAbajo_Vehiculo2Casillas
   ; Antes de mirar si la casilla a bajo el vehiculo esta vacia,
   ; comprobamos que el vehiculo no este ya en el borde inferior.
   ; Para los vehiculos de 3 casillas esto se cumple si estan
   ; en las posiciones 18, 19, 20, 21, 22 o 23
   ld A, (IX+0)   ; Casilla ocupada por el vehiculo (parte posterior)
   cp 18
   ret Z 
   cp 19
   ret Z 
   cp 20
   ret Z 
   cp 21
   ret Z 
   cp 22
   ret Z 
   cp 23
   ret Z 
   ; Comprobamos ahora la casilla bajo el vehiculo (IX+0)+18
   ld B, 0
   ld C, 18
   add A, C       ; A (posicion del coche) + 18
   ld C, A
   ld HL, TABLERO
   add HL, BC
   ld A, (HL)
   cp 0
   ret NZ         ; La casilla esta ocupada, no podemos mover el vehiculo. Fin.

   ;;;;; TEST ;;;;;;
   ld A, COLOR_BRIGHT_BLUE
   call ColorBorde

   ; Iniciamos la animacion de movimiento hacia abajo, 1 casilla = 28 lineas
   ld A, DIR_ABAJO
   ld (DIR_ANIM), A
   ld A, 0
   ld (OFFSET_ANIM_ACTUAL), A 
   ld A, 28 
   ld (OFFSET_ANIM_FINAL), A
   ret

MueveVehiculoAbajo_Vehiculo2Casillas:
   ; Antes de mirar si la casilla bajo el vehiculo esta vacia,
   ; comprobamos que el vehiculo no este ya en el borde inferior.
   ; Para los vehiculos de 2 casillas esto se cumple si estan
   ; en las posiciones 24, 25, 26, 27,28 o 29
   ld A, (IX+0)   ; Casilla ocupada por el vehiculo (parte posterior)
   cp 24
   ret Z 
   cp 25
   ret Z 
   cp 26
   ret Z 
   cp 27
   ret Z 
   cp 28
   ret Z 
   cp 29
   ret Z 
   ; Comprobamos ahora la casilla bajo el vehiculo (IX+0)+12
   ld B, 0
   ld C, 12
   add A, C       ; A (posicion del coche) + 12
   ld C, A
   ld HL, TABLERO
   add HL, BC
   ld A, (HL)
   cp 0
   ret NZ         ; La casilla esta ocupada, no podemos mover el vehiculo. Fin.

   ;;;;; TEST ;;;;;;
   ld A, COLOR_BRIGHT_BLUE
   call ColorBorde

   ; Iniciamos la animacion de movimiento hacia abajo, 1 casilla = 28 lineas
   ld A, DIR_ABAJO
   ld (DIR_ANIM), A
   ld A, 0
   ld (OFFSET_ANIM_ACTUAL), A 
   ld A, 28 
   ld (OFFSET_ANIM_FINAL), A
   ret

