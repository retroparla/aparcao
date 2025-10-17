; Estructura de un nivel
; -Numero de nivel
; -Numero de coches
; -Array de coches:
;  -Pos: casilla donde esta la parte trasera (0-35)
;  -Orientacion (0 horizontal, 1 vertical)
;  -Tipo de coche (1-15, 1 es el coche rojo)

TestHorizontal:
DB 0
DB 16
DB 0, 0, 1
DB 2, 0, 2
DB 4, 0, 3
DB 6, 0, 13
DB 9, 0, 14
DB 12, 0, 4
DB 14, 0, 5
DB 16, 0, 6
DB 18, 0, 7
DB 20, 0, 8
DB 22, 0, 9
DB 24, 0, 10
DB 26, 0, 11
DB 28, 0, 12
DB 30, 0, 15
DB 33, 0, 16

TestVertical:
DB 255
DB 16
DB 0, 1, 1
DB 1, 1, 2
DB 2, 1, 3
DB 3, 1, 4
DB 4, 1, 13
DB 5, 1, 14
DB 12, 1, 5
DB 13, 1, 6
DB 14, 1, 7
DB 15, 1, 8
DB 22, 1, 15
DB 23, 1, 16
DB 24, 1, 9
DB 25, 1, 10
DB 26, 1, 11
DB 27, 1, 12

Nivel1:
DB 1           ; Nivel
DB 5           ; Numero de coches
DB 12, 0, 1    ; Coche 1 (rojo)
DB 4, 0, 4     ; Coche 2
DB 2, 1, 13    ; Coche 3
DB 18, 0, 14   ; Coche 4
DB 23, 1, 15   ; Coche 5

Nivel2:
DB 1           ; Nivel
DB 6           ; Numero de coches
DB 15, 0, 1    ; Coche 1 (rojo)
DB 21, 1, 4     ; Coche 2
DB 28, 0, 5    ; Coche 3
DB 2, 1, 15   ; Coche 4
DB 18, 0, 13   ; Coche 5
DB 11, 1, 14   ; Coche 6


Nivel3:
DB 1           ; Nivel
DB 10           ; Numero de coches
DB 12, 0, 1    ; Coche 1 (rojo)
DB 0, 1, 4     ; Coche 2
DB 1, 1, 5    ; Coche 3
DB 2, 0, 6     ; Coche 4
DB 8, 0, 7    ; Coche 5
DB 4, 1, 8    ; Coche 6
DB 14, 1, 9    ; Coche 7
DB 26, 1, 10   ; Coche 8
DB 22, 1, 11   ; Coche 9
DB 15, 1, 14   ; Coche 10