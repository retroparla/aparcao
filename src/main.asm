org   #100 

INCLUDE "constantes.asm"

InicioCodigo:
   di ; Deshabilita interrupciones y el firmware del CPC

   ld SP, #7F00       ; Pila 
   ld BC, #C9FB      ; 0038 EI + RET
   ld (#38), BC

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



   ld HL, Nivel1
   call InicializaNivel
   call ActualizaMatrizTablero
   call PintaBordillo
   call PintaTablero
   call PintaVehiculos

   call PintaCursor

   ; Instalamos nuestra rutina de servicio de interrupciones
   ; justo después del VSync
   di 
   call VSync
   ld A, #C3         ; JP
   ld (#38), A       ; 0038 JP
   ld HL, Interrupcion0      
   ld (#39), HL      ; 0038 JP Int0
   ei    ; Restaura interrupciones

   ; ld HL, #C0A4
   ; call Seleccion1x1

   ; ld HL, #C0A4+35
   ; call Seleccion2V

   ; ld HL, #E3C4+35
   ; call Seleccion3V


   ; ld HL, #C2D4
   ; call Seleccion2H

   ; ld HL, #E194+7
   ; call Seleccion1x1

   ; ld HL, #E3C4
   ; call Seleccion3H

   ; ld HL, #C0A4+14
   ; call Seleccion3V

Loop: 


   jp Loop

INCLUDE "niveles.asm"
INCLUDE "tablero.asm"
INCLUDE "interrupciones.asm"
INCLUDE "graficos.asm"
INCLUDE "cursor.asm"
INCLUDE "teclado.asm"
INCLUDE "gCoches2H.asm"
INCLUDE "gCoches2V.asm"
INCLUDE "gCoches3H.asm"
INCLUDE "gCoches3V.asm"
INCLUDE "gSeleccion.asm"
INCLUDE "gCasillas.asm"
INCLUDE "gBordillo.asm"
INCLUDE "variables.asm"   