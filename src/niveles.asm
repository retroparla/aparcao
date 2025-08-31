; Estructura de un nivel
; -Numero de nivel
; -Numero de coches
; -Array de coches:
;  -Pos: casilla donde esta la parte trasera (0-35)
;  -Orientacion (0 horizontal, 1 vertical)
;  -Tipo de coche (1-15, 1 es el coche rojo)


Nivel1:
DB 1           ; Nivel
DB 5           ; Numero de coches
DB 12, 0, 1    ; Coche 1 (rojo)
DB 4, 0, 2     ; Coche 2
DB 2, 1, 13    ; Coche 3
DB 18, 0, 14   ; Coche 4
DB 23, 1, 15   ; Coche 5

