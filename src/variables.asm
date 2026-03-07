; PALETA="7,0,2,6,8,9,10,11,12,13,14,15,18,24,25,26"
PALETA:
   DB COLOR_WHITE, COLOR_BLACK, COLOR_BRIGHT_BLUE, COLOR_BRIGHT_RED
   DB COLOR_BRIGHT_MAGENTA, COLOR_GREEN, COLOR_CYAN
   DB COLOR_SKY_BLUE, COLOR_YELLOW
   DB COLOR_PASTEL_BLUE, COLOR_ORANGE, COLOR_BRIGHT_GREEN
   DB COLOR_BRIGHT_YELLOW, COLOR_PASTEL_YELLOW, COLOR_BRIGHT_WHITE

MAPA_TECLADO DS 10   ; Estado de todas las teclas del teclado

; Tablero 6x6
; 0 = casilla vacia, 1-16 = indice del vehiculo en NIVEL_ACTUAL
TABLERO DB 0,0,0,0,0,0
        DB 0,0,0,0,0,0
        DB 0,0,0,0,0,0
        DB 0,0,0,0,0,0
        DB 0,0,0,0,0,0
        DB 0,0,0,0,0,0


; Numero de casilla ocupado por el cursor de seleccion
POS_CURSOR DB 0

; Casilla a repintar cuando se mueve el cursor
REPINTA_CASILLA DB 0

; Indica que hay un repintado de casillas pendiente
REPINTA_FLAG DB 0

; Vehiculo actualmente seleccionado (0 si ninguno)
VEHICULO_SELECCIONADO DB 0

; Puntero a los datos del vehiculo seleccionado (en NIVEL_ACTUAL)
VEHICULO_SELECCIONADO_PTR DW 0

; Punteros a los dos frames de la animacion del vehiculo activo
FRAME_ANIM_0 DW 0
FRAME_ANIM_1 DW 0

; Contador del numero de iteraciones del bucle principal que han 
; transcurrido desde que se pinto el ultimo frame. Asi controlamos
; la velocidad de la animacion de los vehiculos cambiando de frame
; cuando FRAME_CONT llegue al valor de la constante VEL_ANIM.
FRAME_CONT DB 0

; Ultimo frame pintado en la animacion (0 o 1)
FRAME_NUM DB 0

; CURSOR_LIBRE (0): el cursor esta sobre una casilla vacia
; CURSOR_SELECCIONADO (1): el cursor esta sobre un vehiculo
; CURSOR_ACTIVADO (2): se ha seleccionado el vehiculo bajo el cursor
MODO_CURSOR DB 0

; Encada ciclo de animacion de los vehiculos moviendose se va incrementando
; la variable OFFSET_ANIM_ACTUAL hasta llegar a OFFSET_ANIM_FINAL.
; Asi controlamos la distancia recorrida por cada vehiculo.
; En los vehiculos horizontales la distancia es en bytes (2 pixels/byte)
; y en los verticales la distancia es en lineas de pantalla.
OFFSET_ANIM_ACTUAL DB 0
OFFSET_ANIM_FINAL DB 0

; Dimensiones del sprite a copiar y offset aplicado en CopiaCasillasMaskOffset
COPIA_OFFSET   DB 0
COPIA_ANCHO    DB 0
COPIA_ALTO     DB 0

; Direccion del movimiento: 0 ninguna, 1 derecha, 2 izquierda, 3 arriba, 4 abajo
DIR_ANIM DB 0

; Datos necesarios para repintar un vehiculo cuando el cursor sale de el.
; La captura esta guardada en COPIA_VEHICULO.
RESTAURA_VEHICULO DW 0     ; Direccion de la memoria de video a restaurar
                  DB 0     ; Numero de lineas del sprite
                  DB 0     ; Orientacion: 0 horizontal, 1 vertical

; Situacion del nivel actual. La misma estructura de la definicion
; de niveles pero ampliamos añadiendo el sprite correspondiente a
; cada coche dependiendo del tipo y la orientacion.
; Reservamos espacio para un maximo de 16 coches
NIVEL_ACTUAL:
   DB 0     ; Numero del nivel en BCD (para el marcador)
   DB 0     ; Numero total de coches en el nivel
   DS 5*16  ; Info de los 16 coches maximo (posicion, orientacion, tipo, direccion del sprite (2 bytes))

; Nivel inicial segun la dificultad elegida
NIVEL_INICIAL DB 0   

; Posicion en memoria de video de cada una de las 36 casillas
; del tablero, para acelerar el pintado de los coches
POS_CASILLAS:
   DW #C0A4, #C0A4+7, #C0A4+14, #C0A4+21, #C0A4+28, #C0A4+35
   DW #E194, #E194+7, #E194+14, #E194+21, #E194+28, #E194+35
   DW #C2D4, #C2D4+7, #C2D4+14, #C2D4+21, #C2D4+28, #C2D4+35
   DW #E3C4, #E3C4+7, #E3C4+14, #E3C4+21, #E3C4+28, #E3C4+35
   DW #C504, #C504+7, #C504+14, #C504+21, #C504+28, #C504+35
   DW #E5F4, #E5F4+7, #E5F4+14, #E5F4+21, #E5F4+28, #E5F4+35   

; Sprite que se usa para pintar cada casilla
COLOR_CASILLAS:
   DW Casilla_0, Casilla_1, Casilla_0, Casilla_1, Casilla_0, Casilla_1
   DW Casilla_1, Casilla_0, Casilla_1, Casilla_0, Casilla_1, Casilla_0
   DW Casilla_0, Casilla_1, Casilla_0, Casilla_1, Casilla_0, Casilla_1
   DW Casilla_1, Casilla_0, Casilla_1, Casilla_0, Casilla_1, Casilla_0
   DW Casilla_0, Casilla_1, Casilla_0, Casilla_1, Casilla_0, Casilla_1
   DW Casilla_1, Casilla_0, Casilla_1, Casilla_0, Casilla_1, Casilla_0

; Listado de sprites de los coches (horizontales y verticales)
SPRITES_HORIZONTALES:
   DW 0, Coche2H_00, Coche2H_01, Coche2H_02, Coche2H_03, Coche2H_04, Coche2H_05, Coche2H_06 
   DW Coche2H_07, Coche2H_08, Coche2H_09, Coche2H_10, Coche2H_11
   DW Coche3H_0, Coche3H_1, Coche3H_2, Coche3H_3

SPRITES_HORIZONTALES_2:    ; Segundo frame de la animacion
   DW 0, Coche2Hbis_00, Coche2Hbis_01, Coche2Hbis_02, Coche2Hbis_03, Coche2Hbis_04, Coche2Hbis_05, Coche2Hbis_06 
   DW Coche2Hbis_07, Coche2Hbis_08, Coche2Hbis_09, Coche2Hbis_10, Coche2Hbis_11
   DW Coche3Hbis_0, Coche3Hbis_1, Coche3Hbis_2, Coche3Hbis_3

SPRITES_VERTICALES:
   DW 0, Coche2V_00, Coche2V_01, Coche2V_02, Coche2V_03, Coche2V_04, Coche2V_05, Coche2V_06 
   DW Coche2V_07, Coche2V_08, Coche2V_09, Coche2V_10, Coche2V_11
   DW Coche3V_0, Coche3V_1, Coche3V_2, Coche3V_3

SPRITES_VERTICALES_2:      ; Segundo frame de la animacion
   DW 0, Coche2Vbis_00, Coche2Vbis_01, Coche2Vbis_02, Coche2Vbis_03, Coche2Vbis_04, Coche2Vbis_05, Coche2Vbis_06 
   DW Coche2Vbis_07, Coche2Vbis_08, Coche2Vbis_09, Coche2Vbis_10, Coche2Vbis_11
   DW Coche3Vbis_0, Coche3Vbis_1, Coche3Vbis_2, Coche3Vbis_3

; Niveles
LISTA_NIVELES DW Nivel1, Nivel2, Nivel3, Nivel4, Nivel5, Nivel6, Nivel7, Nivel8, Nivel9, Nivel10
              DW Nivel11, Nivel12, Nivel13, Nivel14, Nivel15, Nivel16, Nivel17, Nivel18, Nivel19, Nivel20
              DW Nivel21, Nivel22, Nivel23, Nivel24, Nivel25, Nivel26, Nivel27, Nivel28, Nivel29, Nivel30
              DW Nivel31, Nivel32, Nivel33, Nivel34, Nivel35, Nivel36, Nivel37, Nivel38, Nivel39, Nivel40

; Estado actual de las teclas pulsadas
; Bits: (MSB) N/A, ENTER, ESC, FIRE, RIGHT, LEFT, DOWN, UP (LSB)
TECLAS_PULSADAS DB 0

; 0 si no hay tecla pulsada, 1 si hay tecla pulsada
TECLA_PULSADA DB 0

RANDSEED DW #475F

; Buffer de memoria usado para guardar el fondo al pintar el texto de salir del juego
BUFFER_PANTALLA DS 80*16   ; 80 bytes por linea * 16 lineas

; Textos
TEXTO_NIVEL DB "NIVEL", #FF
TEXTO_TILDE DB 97, #FF
TEXTO_SACALO DB 94, "SACALO", 95, #FF
TEXTO_RETROPARLA DB "RETROPARLA", 64, 56, 54, 56, 60, #FF
TEXTO_NIVEL_PRINCIPIANTE DB 55, 64, "PRINCIPIANTE", #FF
TEXTO_NIVEL_INTERMEDIO DB 56, 64, "INTERMEDIO", #FF
TEXTO_NIVEL_AVANZADO DB 57, 64, "AVANZADO", #FF
TEXTO_NIVEL_EXPERTO DB 58, 64, "EXPERTO", #FF
TEXTO_GENIAL DB 94, "GENIAL", 95, #FF
TEXTO_SUBE_NIVEL DB 94, "AHORA", 64, "MAS", 64, "DIFICIL", 95, #FF
TEXTO_JUEGO_COMPLETADO DB 94, "JUEGO", 64, "COMPLETADO", 95, #FF
TEXTO_SALIR_JUEGO DB "@@[SALIR@S","\\","N]@@", #FF

LAST_TABLA_MASCARAS:

ORG #9F00   ; Alineamos la tabla de mascaras a 256 bytes para acelerar la busqueda
               ;    0    1    2    3    4    5    6    7    8    9    A    B    C    D    E    F
TABLA_MASCARAS DB #FF, #AA, #55, #00, #AA, #AA, #00, #00, #55, #00, #55, #00, #00, #00, #00, #00   ; 0
               DB #AA, #AA, #00, #00, #AA, #AA, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00   ; 1
               DB #55, #00, #55, #00, #00, #00, #00, #00, #55, #00, #55, #00, #00, #00, #00, #00   ; 2
               DB #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00   ; 3
               DB #AA, #AA, #00, #00, #AA, #AA, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00   ; 4
               DB #AA, #AA, #00, #00, #AA, #AA, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00   ; 5
               DB #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00   ; 6
               DB #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00   ; 7
               DB #55, #00, #55, #00, #00, #00, #00, #00, #55, #00, #55, #00, #00, #00, #00, #00   ; 8
               DB #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00   ; 9
               DB #55, #00, #55, #00, #00, #00, #00, #00, #00, #00, #55, #00, #00, #00, #00, #00   ; A
               DB #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00   ; B
               DB #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00   ; C
               DB #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00   ; D
               DB #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00   ; E
               DB #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00   ; F


; Doble buffer para pintar los vehiculos moviendose.
; Es un espacio de 4x1 o 1x4 casillas que sirve tanto
; para los coches como para los camiones. Aqui se pintan
; tres o cuatro casillas del tablero y por encima 
; el vehiculo que se esta moviendo usando la rutina 
; de pintado con mascara. Luego este buffer se copia
; en memoria de video con la rutina de pintado
; sin mascara para que no nos pille el retrazo.
DOBLE_BUFFER DS 1568 ; 56x28 (4 casillas horizontales) o 14x112 (4 verticales)

; Copia aqui el vehiculo seleccionado antes de pintar 
; las esquinas del cursor. Asi podemos restaurarlo
; cuando el cursor sale de ahi (siempre que no se haya
; movido el vehiculo). Hay espacio para vehiculos de
; dos o tres casillas en vertical u horizontal.

LAST_BYTE: