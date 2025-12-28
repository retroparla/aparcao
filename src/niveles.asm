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
DB 1           ; Nivel en BCD
DB 5           ; Numero de coches
DB 12, 0, 1    ; Coche 1 (rojo)
DB 4, 0, 4     ; Coche 2
DB 2, 1, 13    ; Coche 3
DB 18, 0, 14   ; Coche 4
DB 23, 1, 15   ; Coche 5

Nivel2:
DB 2           ; Nivel en BCD
DB 6           ; Numero de coches
DB 15, 0, 1    ; Coche 1 (rojo)
DB 21, 1, 2     ; Coche 2
DB 28, 0, 3    ; Coche 3
DB 2, 1, 13   ; Coche 4
DB 11, 1, 14   ; Coche 5
DB 18, 0, 15   ; Coche 6

Nivel3:
DB 3           ; Nivel en BCD
DB 10           ; Numero de coches
DB 12, 0, 1    ; Coche 1 (rojo)
DB 0, 1, 2     ; Coche 2
DB 1, 1, 3    ; Coche 3
DB 2, 0, 4     ; Coche 4
DB 4, 1, 5    ; Coche 5
DB 8, 0, 6    ; Coche 6
DB 14, 1, 7    ; Coche 7
DB 22, 1, 8   ; Coche 8
DB 26, 1, 9   ; Coche 9
DB 15, 1, 13   ; Coche 10

Nivel4:
DB 4
DB 10
DB 12, 0, 1
DB 8, 1, 2
DB 17, 1, 3
DB 24, 1, 4
DB 25, 1, 5
DB 26, 1, 6
DB 28, 0, 7
DB 34, 0, 8
DB 10, 1, 13
DB 18, 0, 14

Nivel5:
DB 5
DB 10
DB 12, 0, 1
DB 17, 1, 2
DB 24, 1, 3
DB 26, 1, 4
DB 28, 0, 5
DB 34, 0, 6
DB 2, 0, 13
DB 6, 0, 14
DB 10, 1, 15
DB 18, 0, 16

Nivel6:
DB 6
DB 10
DB 12, 0, 1
DB 11, 1, 2
DB 18, 1, 3
DB 21, 0, 4
DB 25, 0, 5
DB 27, 1, 6
DB 28, 1, 7
DB 8, 1, 13
DB 23, 1, 14
DB 30, 0, 15

Nivel7:
DB 7
DB 10
DB 14, 0, 1
DB 2, 0, 2
DB 11, 1, 3
DB 20, 1, 4
DB 27, 1, 5
DB 28, 0, 6
DB 34, 0, 7
DB 4, 1, 13
DB 7, 0, 14
DB 21, 0, 15

Nivel8:
DB 8
DB 10
DB 14, 0, 1
DB 0, 0, 2
DB 2, 1, 3
DB 3, 1, 4
DB 4, 0, 5
DB 6, 0, 6
DB 10, 1, 7
DB 11, 1, 8
DB 13, 1, 13
DB 27, 0, 14

Nivel9:
DB 9
DB 10
DB 12, 0, 1
DB 0, 1, 2
DB 1, 0, 3
DB 3, 1, 4
DB 8, 1, 5
DB 11, 1, 6
DB 18, 0, 7
DB 23, 1, 8
DB 26, 1, 9
DB 20, 0, 13

Nivel10:
DB #10
DB 11
DB 15, 0, 1
DB 2, 0, 2
DB 4, 0, 3
DB 11, 1, 4
DB 19, 1, 5
DB 21, 1, 6
DB 22, 0, 7
DB 28, 1, 8
DB 29, 1, 9
DB 1, 1, 13
DB 31, 0, 14

Nivel11:
DB #11
DB 10
DB 12, 0, 1
DB 3, 1, 2
DB 5, 1, 3
DB 17, 1, 4
DB 21, 0, 5
DB 28, 1, 6
DB 31, 0, 7
DB 0, 0, 13
DB 8, 1, 14
DB 24, 0, 15

Nivel12:
DB #12
DB 10
DB 13, 0, 1
DB 0, 0, 2
DB 2, 1, 3
DB 6, 1, 4
DB 25, 1, 5
DB 26, 0, 6
DB 3, 1, 13
DB 4, 1, 14
DB 17, 1, 15
DB 33, 0, 16

Nivel13:
DB #13
DB 14
DB 12, 0, 1
DB 1, 0, 2
DB 9, 1, 3
DB 10, 1, 4
DB 11, 1, 5
DB 14, 1, 6
DB 18, 1, 7
DB 21, 0, 8
DB 25, 0, 9
DB 30, 0, 10
DB 3, 0, 13
DB 6, 0, 14
DB 23, 1, 15
DB 32, 0, 16

Nivel14:
DB #14
DB 9
DB 14, 0, 1
DB 0, 0, 2
DB 2, 1, 3
DB 6, 1, 4
DB 16, 1, 5
DB 24, 0, 6
DB 29, 1, 7
DB 9, 0, 13
DB 26, 0, 14

Nivel15:
DB #15
DB 14
DB 15, 0, 1
DB 1, 1, 2
DB 2, 0, 3
DB 4, 0, 4
DB 13, 1, 5
DB 17, 1, 6
DB 18, 1, 7
DB 21, 0, 8
DB 28, 1, 9
DB 29, 1, 10
DB 0, 1, 13
DB 9, 0, 14
DB 25, 0, 15
DB 30, 0, 16

Nivel16:
DB #16
DB 14
DB 12, 0, 1
DB 3, 1, 2
DB 4, 0, 3
DB 10, 0, 4
DB 14, 1, 5
DB 15, 1, 6
DB 16, 1, 7
DB 17, 1, 8
DB 18, 0, 9
DB 24, 1, 10
DB 28, 1, 11
DB 29, 1, 12
DB 25, 0, 13
DB 31, 0, 14

Nivel17:
DB #17
DB 14
DB 12, 0, 1
DB 3, 0, 2
DB 5, 1, 3
DB 6, 0, 4
DB 8, 1, 5
DB 9, 0, 6
DB 17, 1, 7
DB 22, 1, 8
DB 24, 1, 9
DB 25, 0, 10
DB 34, 0, 11
DB 0, 0, 13
DB 15, 1, 14
DB 31, 0, 15

Nivel18:
DB #18
DB 12
DB 13, 0, 1
DB 1, 1, 2
DB 5, 1, 3
DB 15, 1, 4
DB 16, 1, 5
DB 18, 0, 6
DB 24, 1, 7
DB 27, 0, 8
DB 2, 0, 13
DB 17, 1, 14
DB 20, 1, 15
DB 33, 0, 16

Nivel19:
DB #19
DB 11
DB 12, 0, 1
DB 2, 1, 2
DB 11, 1, 3
DB 14, 1, 4
DB 18, 0, 5
DB 22, 1, 6
DB 25, 1, 7
DB 26, 0, 8
DB 3, 0, 13
DB 23, 1, 14
DB 32, 0, 15

Nivel20:
DB #20
DB 10
DB 12, 0, 1
DB 3, 1, 2
DB 4, 0, 3
DB 14, 1, 4
DB 15, 1, 5
DB 17, 1, 6
DB 22, 1, 7
DB 24, 1, 8
DB 29, 1, 9
DB 25, 0, 13