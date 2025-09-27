;**********************************************************
; Cuando el jugador selecciona un vehiculo y pulsar ENTER/FIRE
; el vehiculo comienza el ciclo de animacion de dos fotogramas
; para indicar que esta arrancado y listo para moverse.
; Controlamos la velocidad de la animacion mediante el contador
; FRAME_CONT. Cada frame es pintado en tres pasos:
; 1. Pintamos en DOBLE_BUFFER el fondo de dos o tres casillas.
; 2. Pintamos en DOBLE_BUFFER el sprite del vehiculo (con mascara).
; 3. Copiamos DOBLE_BUFFER a la memoria de video.
; De esta forma usamos DOBLE_BUFFER para preparar el siguiente 
; sprite sin procuparnos del tiempo que tarde en hacerlo.
;***********************************************************
AnimacionVehiculoActivo:
   ; Cambiamos de frame cada ANIM_VEL ciclos
   ld A, (FRAME_CONT)
   cp ANIM_VEL
   jp NZ, AnimacionVehiculoActivo_Fin  ; Todavia no toca
   ld A, 0
   ld (FRAME_CONT), A   ; Reseteamos contador de frames
   ld A, (FRAME_NUM)    ; Frame a pintar (0 o 1)
   cp 0
   jp NZ, AnimacionVehiculoActivo_Frame1
   ld A, 1
   ld (FRAME_NUM), A    ; Siguiente frame 1
   ld BC, FRAME_ANIM_0  ; Sprite que vamos a pintar
   push BC
   jp AnimacionVehiculoActivo_Pinta
AnimacionVehiculoActivo_Frame1:
   ld A, 0
   ld (FRAME_NUM), A    ; Siguiente frame 0
   ld BC, FRAME_ANIM_1  ; Sprite que vamos a pintar
   push BC

AnimacionVehiculoActivo_Pinta:
   ld A, (VEHICULO_SELECCIONADO_PTR)   ; IX = Datos del vehiculo seleccionado
   ld IXL, A   
   ld A, (VEHICULO_SELECCIONADO_PTR+1)
   ld IXH, A

   ; Paso 1: pintar el suelo en DOBLE_BUFFER
   ld A, (IX+0)   ; Posicion del coche (numero de casilla)

   ld HL, Casilla_0
   call Copia2Casillas


   ; Paso 2: pintar con mascara el vehiculo en DOBLE_BUFFER
   pop BC
   ld A, (BC)     ; BC es el puntero al sprite
   ld L, A
   inc BC
   ld A, (BC)
   ld H, A        ; HL = origen del sprite
   call Copia2CasillasMask  ; HL -> DOBLE_BUFFER

   ; Paso 3: volcar DOBLE_BUFFER en pantalla
   ; Obtener la posicion en memoria de video de la primera casilla del vehiculo
   ld HL, POS_CASILLAS  ; Lista de posiciones de memoria de video de las casillas
   ld D, 0
   ld E, (IX+0)   ; Casilla ocupada por el coche
   add HL, DE
   add HL, DE     ; Posicion de memoria de video de la casilla del coche
   ld E, (HL)
   inc HL
   ld D, (HL)
   ex DE, HL      ; HL = memoria de video de la casilla a pintar
   ld DE, DOBLE_BUFFER  ; Origen del sprite
   call VSync     ; Ojo, esperamos al retrazo de la pantalla
   call PintaBloque28
   ret
AnimacionVehiculoActivo_Fin:
   ; Incrementamos el contador de frames y salimos
   inc A
   ld (FRAME_CONT), A
   ret

