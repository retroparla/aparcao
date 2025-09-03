; PALETA="0,2,6,8,9,10,11,12,13,14,15,18,24,25,26"
PALETA:
   DB COLOR_BLACK, COLOR_BRIGHT_BLUE, COLOR_BRIGHT_RED
   DB COLOR_BRIGHT_MAGENTA, COLOR_GREEN, COLOR_CYAN
   DB COLOR_SKY_BLUE, COLOR_YELLOW, COLOR_WHITE
   DB COLOR_PASTEL_BLUE, COLOR_ORANGE, COLOR_BRIGHT_GREEN
   DB COLOR_BRIGHT_YELLOW, COLOR_PASTEL_YELLOW, COLOR_BRIGHT_WHITE

MAPA_TECLADO DS 10   ; Estado de todas las teclas del teclado

; Tablero 6x6
; 0 = casilla vacia, 1-15 = tipo de vehiculo
TABLERO DB 0,0,0,0,0,0
        DB 0,0,0,0,0,0
        DB 0,0,0,0,0,0
        DB 0,0,0,0,0,0
        DB 0,0,0,0,0,0
        DB 0,0,0,0,0,0

; Situacion del nivel actual. La misma estructura de la definicion
; de niveles pero ampliamos añadiendo el sprite correspondiente a
; cada coche dependiendo del tipo y la orientacion.
; Reservamos espacio para un maximo de 16 coches
NIVEL_ACTUAL:
   DB 0     ; Numero del nivel
   DB 0     ; Numero total de coches en el nivel
   DS 5*16  ; Info de los 16 coches maximo (posicion, orientacion, tipo, direccion del sprite (2 bytes))

; Posicion en memoria de video de cada una de las 36 casillas
; del tablero, para acelerar el pintado de los coches
POS_CASILLAS:
   DW #C0A4, #C0A4+7, #C0A4+14, #C0A4+21, #C0A4+28, #C0A4+35
   DW #E194, #E194+7, #E194+14, #E194+21, #E194+28, #E194+35
   DW #C2D4, #C2D4+7, #C2D4+14, #C2D4+21, #C2D4+28, #C2D4+35
   DW #E3C4, #E3C4+7, #E3C4+14, #E3C4+21, #E3C4+28, #E3C4+35
   DW #C504, #C504+7, #C504+14, #C504+21, #C504+28, #C504+35
   DW #E5F4, #E5F4+7, #E5F4+14, #E5F4+21, #E5F4+28, #E5F4+35   

; Listado de sprites de los coches (horizontales y verticales)
SPRITES_HORIZONTALES:
   DW Coche2H_00, Coche2H_01, Coche2H_02, Coche2H_03, Coche2H_04, Coche2H_05, Coche2H_06 
   DW Coche2H_07, Coche2H_08, Coche2H_09, Coche2H_10, Coche2H_11, Coche2H_12
   DW Coche3H_0, Coche3H_1, Coche3H_2, Coche3H_3

SPRITES_VERTICALES:
   DW Coche2V_00, Coche2V_01, Coche2V_02, Coche2V_03, Coche2V_04, Coche2V_05, Coche2V_06 
   DW Coche2V_07, Coche2V_08, Coche2V_09, Coche2V_10, Coche2V_11, Coche2V_12
   DW Coche3V_0, Coche3V_1, Coche3V_2, Coche3V_3

; Estado actual de las teclas pulsadas
; Bits: (MSB) N/A, ENTER, ESC, FIRE, RIGHT, LEFT, DOWN, UP (LSB)
TECLAS_PULSADAS DB 0

RANDSEED DW #475F

; Buffer de memoria usado para guardar el fondo al pintar el texto de salir del juego
BUFFER_PANTALLA DS 80*16   ; 80 bytes por linea * 16 lineas

