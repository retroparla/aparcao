org   #100 

INCLUDE "constantes.asm"

InicioCodigo:
   di ; Deshabilita interrupciones y el firmware del CPC

   ld SP, #C000    ; Pila 

   ; Inicializacion paleta, borde, modo de video
   ld HL, PALETA
   ld B, 16
   call ColoresPaleta

   ld A, 0  
   call ModoPantalla

Inicializacion:
   ; Inicializacion de las variables principales. Asi aseguramos
   ; que al pulsar ESC y volver al menu principal todo funcione
   ; igual que cuando arranca el juego por primera vez.
   ld A, 0
   ld (POS_CURSOR), A 
   ld (REPINTA_CASILLA), A 
   ld (REPINTA_FLAG), A 
   ld (VEHICULO_SELECCIONADO), A 
   ld (VEHICULO_SELECCIONADO_PTR), A 
   ld (VEHICULO_SELECCIONADO_PTR+1), A 
   ld (FRAME_ANIM_0), A 
   ld (FRAME_ANIM_0+1), A 
   ld (FRAME_ANIM_1), A 
   ld (FRAME_ANIM_1+1), A 
   ld (FRAME_CONT), A 
   ld (FRAME_NUM), A 
   ld (MODO_CURSOR), A 
   ld (OFFSET_ANIM_ACTUAL), A 
   ld (OFFSET_ANIM_FINAL), A 
   ld (COPIA_OFFSET), A 
   ld (COPIA_ANCHO), A 
   ld (COPIA_ALTO), A 
   ld (DIR_ANIM), A 
   ld (RESTAURA_VEHICULO), A 
   ld (RESTAURA_VEHICULO+1), A 
   ld (RESTAURA_VEHICULO+2), A 
   ld (RESTAURA_VEHICULO+3), A 
   ld (NIVEL_INICIAL), A 

MuestraMenuPrincipal:

   ; Fondo y borde verde
   ld A, 0
   call LimpiaPantalla
   ld A, COLOR_WHITE
   call ColorBorde

   ; Menu principal
   call MenuPrincipal

   ; Borra pantalla
   ld A, 0
   call LimpiaPantalla

   ; Menu seleccion de nivel. 
   ; NIVEL_DIFICULTAD tiene el nivel de dificultad
   ; elegido por el jugador (0 ninguno, 1 principiante,
   ; 2 intermedio, 3 avanzado, 4 experto)
   call MenuNiveles

   ; Si A=255 el jugador no ha seleccionado ninguna opcion,
   ; volvemos al menu principal. En caso contrario, el nivel
   ; seleccionado ha quedado guardado en NIVEL_INICIAL
   cp 255
   jr Z, MuestraMenuPrincipal

ResetNivel:

   ld A, 0
   ld (POS_CURSOR), A
   ld (MODO_CURSOR), A
   ld (VEHICULO_SELECCIONADO), A
   ld (REPINTA_FLAG), A

   ; Borra pantalla
   ld A, 0
   call LimpiaPantalla

   ; Textos
   ld HL, #C4B0 + 48
   ld BC, TEXTO_SACALO
   ld DE, FuenteMinitileset
   call PintaTexto   
   ld HL, #C460 + 56
   ld BC, TEXTO_TILDE
   ld DE, FuenteMinitileset
   call PintaTexto   
   ld HL, #C6E0 + 50
   ld BC, TEXTO_NIVEL
   ld DE, FuenteMinitileset
   call PintaTexto 

   ; Coche
   ld HL, #C550 + 56
   ld DE, Coche2H_00
   ld A, 28
   call PintaBloque28Mask

   ; Logo
   ld A, 28    ; Ancho
   ld (COPIA_ANCHO), A
   ld A, 20    ; Alto
   ld (COPIA_ALTO), A
   ld BC, #7E4; #800-ancho
   ld DE, Aparcao
   ld HL, #C0A0 + 50
   call PintaBloque

   ; Flecha
   ld HL, #DAD0 + 50
   ld DE, Flecha
   ld A, 20
   ld (COPIA_ALTO), A
   ld A, 9
   ld (COPIA_ANCHO), A
   ld BC, #7F7
   call PintaBloqueMask
   
IniciaJuego:

   ; Dependiendo del nivel de dificultad elegido
   ; empezamos en un determinado nivel del juego.
   ; Buscamos el puntero al nivel que vamos a jugar
   ; usando NIVEL_INICIAL como indice sobre la lista
   ld HL, LISTA_NIVELES    ; Buscamos el puntero al siguiente nivel
   ld A, (NIVEL_INICIAL)
   ld B, 0
   ld C, A
   add HL, BC
   add HL, BC
   ld E, (HL)
   inc HL
   ld D, (HL)
   ex DE, HL   ; HL apunta al nivel elegido
   call InicializaNivel
   call ActualizaMatrizTablero
   call PintaBordillo
   call PintaTablero
   call PintaVehiculos
   call PintaNumeroNivel

   call PintaCursor

; Para este juego no hace falta tener el bucle principal dividido entre interrupciones.
; Metemos todo el bucle del juego en el main.
Loop: 

   ; No comprobar las teclas de direccion cuando acabamos
   ; de deseleccionar un coche tras moverlo. Si se pulsa
   ; direccion rapidamente antes de acabar la animacion del coche
   ; no se repinta bien (gracias al mejor betatester de RetroParla 2026)
   ld A, (MODO_CURSOR)
   cp CURSOR_ACTIVADO_FIN  ; Ultimo frame antes de pararlo
   jp Z, Loop_Repinta

   ; Lee el teclado completo
   call LeerTeclado

   ; Si tenemos un vehiculo moviendose, lo animamos
   ; sin hacer caso al teclado.
   ; Si comprobamos esto antes de leer el teclado
   ; aceleramos la animacion de desplazamiento.
   ld A, (DIR_ANIM)
   cp DIR_STOP
   jr Z, Loop_LeeTeclado
   call AnimacionVehiculoMovimiento
   jp Loop_Fin
   
Loop_LeeTeclado:
   ; Comprueba las teclas pulsadas
   ld HL, TECLAS_PULSADAS
   ld D, (HL)

   ; Si sigue pulsada la misma tecla, ignorarla
   ; para evitar repeticiones
   ld A, (TECLA_PULSADA)
   cp 0
   jr Z, Loop_CompruebaTeclas ; No habia tecla pulsada antes
   cp D
   jp Z, Loop_Repinta ; Sigue pulsada la misma tecla, la ignoramos      


Loop_CompruebaTeclas:
   ; Guardamos la nueva tecla pulsada antes de nada
   ld A, D
   ld (TECLA_PULSADA), A

   ; Derecha?
   bit KEY_RIGHT, D
   jr Z, Loop_CompruebaIzquierda
   ld A, (MODO_CURSOR)
   cp CURSOR_ACTIVADO      ; Coche arrancado?
   jp NZ, Loop_CompruebaDerecha_MueveCursor
   ; Caso especial: si el vehiculo seleccionado es
   ; el rojo y estamos en la casilla 16, hemos resuelto el nivel. 
   ld IX, (VEHICULO_SELECCIONADO_PTR)   ; IX = Datos del vehiculo seleccionado
   ld A, (IX+2)   ; Tipo de vehiculo (1-16)
   cp 1          ; Es el coche rojo (1)?
   jp NZ, Loop_MueveVehiculoDerecha
   ld A, (IX+0)   ; Casilla ocupada por el vehiculo (parte posterior)
   cp 16          ; Esta en la casilla 16?
   jp NZ, Loop_MueveVehiculoDerecha
   ld A, (NIVEL_INICIAL)    ; Numero del nivel actual
   inc A                   
   ld (NIVEL_INICIAL), A
   call FinDeNivel   ; Mensaje de nivel completado
   ld A, (NIVEL_INICIAL)
   cp 40                ; Ojo que ya nos hemos pasado el juego (40 niveles)!
   jp Z, Inicializacion ; Reiniciamos el juego en ese caso
   jp ResetNivel           ; o pasamos a la siguiente fase

Loop_MueveVehiculoDerecha:
   call MueveVehiculoDerecha  ; Movemos el coche
   jr Loop_Repinta
Loop_CompruebaDerecha_MueveCursor:
   call MueveCursorDerecha ; O movemos el cursor
   jr Loop_Repinta

Loop_CompruebaIzquierda
   ; Izquierda?
   bit KEY_LEFT, D
   jr Z, Loop_CompruebaArriba
   ld A, (MODO_CURSOR)
   cp CURSOR_ACTIVADO      ; Coche arrancado?
   jp NZ, Loop_CompruebaIzquierda_MueveCursor
   call MueveVehiculoIzquierda  ;Movemos el coche
   jr Loop_Repinta
Loop_CompruebaIzquierda_MueveCursor:
   call MueveCursorIzquierda
   jr Loop_Repinta

Loop_CompruebaArriba:
   ; Arriba?
   bit KEY_UP, D
   jr Z, Loop_CompruebaAbajo
   ld A, (MODO_CURSOR)
   cp CURSOR_ACTIVADO      ; Coche arrancado?
   jp NZ, Loop_CompruebaArriba_MueveCursor
   call MueveVehiculoArriba  ;Movemos el coche
   jr Loop_Repinta
Loop_CompruebaArriba_MueveCursor:
   call MueveCursorArriba
   jr Loop_Repinta

Loop_CompruebaAbajo:
   ; Abajo?
   bit KEY_DOWN, D
   jr Z, Loop_CompruebaEnter
   ld A, (MODO_CURSOR)
   cp CURSOR_ACTIVADO      ; Coche arrancado?
   jp NZ, Loop_CompruebaAbajo_MueveCursor
   call MueveVehiculoAbajo  ;Movemos el coche
   jr Loop_Repinta
Loop_CompruebaAbajo_MueveCursor:
   call MueveCursorAbajo
   jr Loop_Repinta

Loop_CompruebaEnter:
   ; Enter?
   bit KEY_FIRE, D
   jr Z, Loop_CompruebaEscape
   call ActivaVehiculo
   jr Loop_Repinta

Loop_CompruebaEscape:
   ; Escape? Preguntamos al jugador si quiere salir
   bit KEY_ESCAPE, D
   jr Z, Loop_Repinta
   jp PreguntaSalir

Loop_Repinta:
   ; El flag de repintado esta a 1 si ha habido un movimiento
   ld A, (REPINTA_FLAG)
   cp 1
   jr NZ, Loop_CompruebaAnimacionActivo
   ; Primero restauramos la casilla donde estaba el cursor anteriormente
   call RepintaCasilla
   ; Y luego se pinta en su nueva posicion
   call PintaCursor
   ; Reseteamos el flag de repintado
   ld A, 0
   ld (REPINTA_FLAG), A



Loop_CompruebaAnimacionActivo:
   ; Si tenemos un vehiculo activo, lo animamos
   ld A, (MODO_CURSOR)
   cp CURSOR_ACTIVADO
   call Z, AnimacionVehiculoActivo
   ld A, (MODO_CURSOR)
   cp CURSOR_ACTIVADO_FIN  ; Ultimo frame antes de pararlo
   call Z, AnimacionVehiculoActivo


Loop_Fin:
   jp Loop

INCLUDE "niveles.asm"
INCLUDE "tablero.asm"
INCLUDE "vehiculos.asm"
INCLUDE "graficos.asm"
INCLUDE "animaciones.asm"
INCLUDE "cursor.asm"
INCLUDE "teclado.asm"
INCLUDE "texto.asm"
INCLUDE "menu.asm"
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
INCLUDE "gFuenteMini.asm"
INCLUDE "gAparcao.asm"
INCLUDE "gFlecha.asm"
INCLUDE "variables.asm"  