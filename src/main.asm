org   #100 

INCLUDE "constantes.asm"

InicioCodigo:
   di ; Deshabilita interrupciones y el firmware del CPC

   ld SP, #7F00       ; Pila 

   ; Inicializacion paleta, borde, modo de video
   ld HL, PALETA
   ld B, 16
   call ColoresPaleta

   ld A, 0  
   call ModoPantalla

   ; Fondo y borde verde
   ld A, #f0
   call LimpiaPantalla
   ld A, COLOR_GREEN
   call ColorBorde

IniciaJuego:



   ld HL, TestHorizontal
   call InicializaNivel
   call ActualizaMatrizTablero
   call PintaBordillo
   call PintaTablero
   call PintaVehiculos

   call PintaCursor

; Para este juego no hace falta tener el bucle principal dividido entre interrupciones.
; Metemos todo el bucle del juego en el main.
Loop: 

   ; Lee el teclado completo
   call LeerTeclado

   ; Comprueba las teclas pulsadas
   ld HL, TECLAS_PULSADAS
   ld D, (HL)

   ; Si sigue pulsada la misma tecla, ignorarla
   ; para evitar repeticiones
   ld A, (TECLA_PULSADA)
   cp 0
   jr Z, Loop_CompruebaTeclas ; No habia tecla pulsada antes
   cp D
   jr Z, Loop_GuardaTecla ; Sigue pulsada la misma tecla, la ignoramos      

Loop_CompruebaTeclas:
   ; Derecha?
   bit KEY_RIGHT, D
   jr Z, Loop_CompruebaIzquierda
   call MueveCursorDerecha
   jr Loop_GuardaTecla

Loop_CompruebaIzquierda:
   ; Izquierda?
   bit KEY_LEFT, D
   jr Z, Loop_CompruebaArriba
   call MueveCursorIzquierda
   jr Loop_GuardaTecla

Loop_CompruebaArriba:
   ; Arriba?
   bit KEY_UP, D
   jr Z, Loop_CompruebaAbajo
   call MueveCursorArriba
   jr Loop_GuardaTecla

Loop_CompruebaAbajo:
   ; Abajo?
   bit KEY_DOWN, D
   jr Z, Loop_CompruebaEnter
   call MueveCursorAbajo
   jr Loop_GuardaTecla

Loop_CompruebaEnter:
   ; Enter?
   bit KEY_FIRE, D
   jr Z, Loop_CompruebaEscape
   call ActivaVehiculo
   jr Loop_GuardaTecla

Loop_CompruebaEscape:
   ; ESC?
   bit KEY_ESCAPE, D
   jr Z, Loop_GuardaTecla
 

Loop_GuardaTecla
   ; Guardar la tecla pulsada antes de salir
   ld A, D
   ld (TECLA_PULSADA), A

   ; El flag de repintado esta a 1 si ha habido un movimiento
   ld A, (REPINTA_FLAG)
   cp 1
   jr NZ, Loop_Fin
   ; Primero restauramos la casilla donde estaba el cursor anteriormente
   call RepintaCasilla
   ; Y luego se pinta en su nueva posicion
   call PintaCursor
   ; Reseteamos el flag de repintado
   ld A, 0
   ld (REPINTA_FLAG), A

Loop_Fin:
   ; Si tenemos un vehiculo activo, lo animamos
   ld A, (VEHICULO_ACTIVO)
   cp 1
   call Z, AnimacionVehiculoActivo


   jp Loop

INCLUDE "niveles.asm"
INCLUDE "tablero.asm"
INCLUDE "graficos.asm"
INCLUDE "animaciones.asm"
INCLUDE "cursor.asm"
INCLUDE "teclado.asm"
INCLUDE "gCoches2H.asm"
INCLUDE "gCoches2V.asm"
INCLUDE "gCoches3H.asm"
INCLUDE "gCoches3V.asm"
INCLUDE "gCoches2Hbis.asm"
INCLUDE "gCoches2Vbis.asm"
INCLUDE "gCoches3Hbis.asm"
INCLUDE "gCoches3Vbis.asm"
INCLUDE "gSeleccion.asm"
INCLUDE "gCasillas.asm"
INCLUDE "gBordillo.asm"
INCLUDE "variables.asm"   