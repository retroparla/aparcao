MenuPrincipal:

   ; Logo (entrelazado)
   ld A, 28    ; Ancho
   ld (COPIA_ANCHO), A
   ld A, 20    ; Alto
   ld (COPIA_ALTO), A
   ld BC, #7C8; #800-ancho*2
   ;ld BC, #7EC; #800-ancho
   ;ld BC, #7F2; #800-ancho/2
   ld DE, Aparcao
   ld HL, #C2D0 + 12
   call PintaBloqueDoble

   ld A, 28    ; Ancho
   ld (COPIA_ANCHO), A
   ld A, 20    ; Alto
   ld (COPIA_ALTO), A
   ld BC, #7C8; #800-ancho*2
   ;ld BC, #7EC; #800-ancho
   ;ld BC, #7F2; #800-ancho/2
   ld DE, Aparcao
   ld HL, #CAD0 + 12
   call PintaBloqueDoble

   ; Bordillo superior
   ld HL, #C050
   ld BC, #E050
   call MenuBordillo
   ; Bordillo inferior
   ld HL, #C730
   ld BC, #E730
   call MenuBordillo

   ; RETROPARLA 2026
   ld HL, #C690 + 10
   ld BC, TEXTO_RETROPARLA
   ld DE, FuenteMinitileset
   call PintaTexto 
     

MenuPrincipal_BucleAnimacion:

   call VSync
   ld HL, #C140
   ld DE, Coche2H_00
   ld A, 28
   call PintaBloque28
   ld HL, #C500
   ld DE, Coche2H_05
   ld A, 28
   call PintaBloque28
     
   call VSync
   ld HL, #C140+16
   ld DE, Coche2H_01
   ld A, 28
   call PintaBloque28
   ld HL, #C500+16
   ld DE, Coche2H_07
   ld A, 28
   call PintaBloque28
   
   call VSync
   ld HL, #C140+32
   ld DE, Coche2H_02
   ld A, 28
   call PintaBloque28
   ld HL, #C500+32
   ld DE, Coche2H_08
   ld A, 28
   call PintaBloque28
   
   call VSync
   ld HL, #C140+48
   ld DE, Coche2H_03
   ld A, 28
   call PintaBloque28
   ld HL, #C500+48
   ld DE, Coche2H_06
   ld A, 28
   call PintaBloque28
   
   call VSync
   ld HL, #C140+64
   ld DE, Coche2H_04
   ld A, 28
   call PintaBloque28
   ld HL, #C500+64
   ld DE, Coche2H_11
   ld A, 28
   call PintaBloque28
   
   call VSync
   ld HL, #C140
   ld DE, Coche2Hbis_00
   ld A, 28
   call PintaBloque28
   ld HL, #C500
   ld DE, Coche2Hbis_05
   ld A, 28
   call PintaBloque28

   call VSync
   ld HL, #C140+16
   ld DE, Coche2Hbis_01
   ld A, 28
   call PintaBloque28
   ld HL, #C500+16
   ld DE, Coche2Hbis_07
   ld A, 28
   call PintaBloque28

   call VSync
   ld HL, #C140+32
   ld DE, Coche2Hbis_02
   ld A, 28
   call PintaBloque28
   ld HL, #C500+32
   ld DE, Coche2Hbis_08
   ld A, 28
   call PintaBloque28
   
   call VSync
   ld HL, #C140+48
   ld DE, Coche2Hbis_03
   ld A, 28
   call PintaBloque28
   ld HL, #C500+48
   ld DE, Coche2Hbis_06
   ld A, 28
   call PintaBloque28
   
   call VSync
   ld HL, #C140+64
   ld DE, Coche2Hbis_04
   ld A, 28
   call PintaBloque28
   ld HL, #C500+64
   ld DE, Coche2Hbis_11
   ld A, 28
   call PintaBloque28
   
   ; Esperamos la pulsacion de una tecla
   ld BC, 1    ; Leemos una vez el teclado
   call EsperaTecla
   cp 0
   jp Z, MenuPrincipal_BucleAnimacion
   ret


MenuBordillo:
   push BC  ; Posicion inicial bordillo inferior
   ; Bordillo superior
   ld B, 20
MenuBordillo_Superior:
   push BC
   ld DE, Bordillo_1
   push HL
   call PintaBloque2x4
   pop HL
   inc HL
   ld DE, Bordillo_1
   push HL
   call PintaBloque2x4
   pop HL
   inc HL
   ld DE, Bordillo_0
   push HL
   call PintaBloque2x4
   pop HL
   inc HL
   ld DE, Bordillo_0
   push HL
   call PintaBloque2x4
   pop HL
   inc HL
   pop BC
   djnz MenuBordillo_Superior
   pop HL   ; Posicion inicial bordillo inferior
   ld B, 20
MenuBordillo_Inferior:
   push BC
   ld DE, Bordillo_0
   push HL
   call PintaBloque2x4
   pop HL
   inc HL
   ld DE, Bordillo_0
   push HL
   call PintaBloque2x4
   pop HL
   inc HL
   ld DE, Bordillo_1
   push HL
   call PintaBloque2x4
   pop HL
   inc HL
   ld DE, Bordillo_1
   push HL
   call PintaBloque2x4
   pop HL
   inc HL
   pop BC
   djnz MenuBordillo_Inferior
   ret


MenuNiveles:

   ; 1. PRINCIPIANTE
   ld HL, #C280 + 12
   ld BC, TEXTO_NIVEL_PRINCIPIANTE
   ld DE, FuenteMinitileset
   call PintaTexto 

   ; 2. INTERMEDIO
   ld HL, #C370 + 12
   ld BC, TEXTO_NIVEL_INTERMEDIO
   ld DE, FuenteMinitileset
   call PintaTexto 

   ; 3. AVANZADO
   ld HL, #C460 + 12
   ld BC, TEXTO_NIVEL_AVANZADO
   ld DE, FuenteMinitileset
   call PintaTexto 

   ; 4. EXPERTO
   ld HL, #C550 + 12
   ld BC, TEXTO_NIVEL_EXPERTO
   ld DE, FuenteMinitileset
   call PintaTexto 

; Si hay tecla pulsada, espera a liberarla
MenuNiveles_SueltaTecla:
   ld BC, 1    ; Leemos una vez el teclado
   call EsperaTecla
   cp 0
   jp NZ, MenuNiveles_SueltaTecla 

MenuNiveles_BucleTeclado:
   ; Esperamos la pulsacion de una tecla
   ld BC, 1    ; Leemos una vez el teclado
   call EsperaTecla
   cp 0
   jp Z, MenuNiveles_BucleTeclado
   ; Pulsado 1, 2, 3 o 4?
   ld HL, MAPA_TECLADO     ; Inicio del array de teclas
   ld BC, 7
   add HL, BC   ; Fila 7: teclas 3 y 4
   ld A, (HL)
   bit KEY_4_MASK, A
   jp NZ, MenuNiveles_BucleTeclado_3
   ;ld HL, Nivel20    ; DIFICULTAD EXPERTO = NIVEL 31
   ld A, 30
   ld (NIVEL_INICIAL), A
   ret
MenuNiveles_BucleTeclado_3:
   bit KEY_3_MASK, A
   jp NZ, MenuNiveles_BucleTeclado_2
   ;ld HL, Nivel19    ; DIFICULTAD AVANZADO = NIVEL 21
   ld A, 20
   ld (NIVEL_INICIAL), A
   ret
MenuNiveles_BucleTeclado_2:
   inc HL   ; Fila 8: teclas 1 y 2
   ld A, (HL)
   bit KEY_2_MASK, A
   jp NZ, MenuNiveles_BucleTeclado_1
   ;ld HL, Nivel11    ; DIFICULTAD INTERMEDIO = NIVEL 11
   ld A, 10
   ld (NIVEL_INICIAL), A
   ret
MenuNiveles_BucleTeclado_1:
   bit KEY_1_MASK, A
   jp NZ, MenuNiveles_BucleTeclado_Nada
   ;ld HL, Nivel1     ; DIFICULTAD PRINCIPIANTE = NIVEL 1
   ld A, 0
   ld (NIVEL_INICIAL), A
   ret
MenuNiveles_BucleTeclado_Nada:
   ld A, 255
   ret


; Mensaje de fin de nivel
FinDeNivel:
   ; Borra pantalla
   ld A, 0
   call LimpiaPantalla

   ; Textos
   ld HL, #C320 + 24
   ld BC, TEXTO_GENIAL
   ld DE, FuenteMinitileset
   call PintaTexto   

   ; Subimos de nivel o terminamos el juego?
   ; NIVEL_INICIAL ya se ha
   ; incrementado antes de entrar aqui
   ld A, (NIVEL_INICIAL)    ; Numero del nivel actual
   cp 11
   jp Z, FinDeNivel_CambiaDificultad
   cp 21 
   jp Z, FinDeNivel_CambiaDificultad
   cp 31
   jp Z, FinDeNivel_CambiaDificultad
   cp 41
   jp Z, FinDeNivel_FinDeJuego
   jp FinDeNivel_SueltaTecla
FinDeNivel_CambiaDificultad:
   ; "¡AHORA MAS DIFICIL!"
   ld HL, #C410 + 2
   ld BC, TEXTO_SUBE_NIVEL
   ld DE, FuenteMinitileset
   call PintaTexto 
   jp FinDeNivel_SueltaTecla
FinDeNivel_FinDeJuego:
   ; "¡JUEGO COMPLETADO!"
   ld HL, #C410 + 4
   ld BC, TEXTO_JUEGO_COMPLETADO
   ld DE, FuenteMinitileset
   call PintaTexto 
FinDeNivel_SueltaTecla:
   ld BC, 1    ; Leemos una vez el teclado
   call EsperaTecla
   cp 0
   jp NZ, FinDeNivel_SueltaTecla ; Si hay tecla pulsada, espera a liberarla
FinDeNivel_PulsaTecla:
   ld BC, 1    ; Leemos una vez el teclado
   call EsperaTecla
   cp 0
   jp Z, FinDeNivel_PulsaTecla ; Y ahora esperamos a que la pulse
   ret


   ; Preguntamos si realmente quiere salir al menu principal
PreguntaSalir:
   ; Antes de mostrar el texto de confirmacion,
   ; guardamos el fondo que va a sobreescribir para
   ; luego poder restaurarlo en caso de que el 
   ; jugador elija no salir
   ld HL, #C230
   ld A, 16
   call GuardaFondoPantalla

   ; Mostramos el texto
   ld HL, #C230 + 12
   ld BC, TEXTO_SALIR_JUEGO
   ld DE, FuenteMinitileset
   call PintaTexto

PreguntaSalir_EsperaESC:
   ; Esperamos a que se suelte la tecla ESC
   ld B, 0
   ld C, 1   ; Numero de veces que comprueba el teclado
   call EsperaTecla
   cp 0        ; Ninguna tecla pulsada
   jp NZ, PreguntaSalir_EsperaESC

PreguntaSalir_EsperaRespuesta:
   ; Esperamos a que el jugador elija Si o No
   ; Leemos la fila 47 del teclado (X, C, D, S, W, E, 3, 4)
   ld A, #47
   call LeerFilaTeclado
   bit 4, A    ; S pulsada?
   jp NZ, PreguntaSalir_CompruebaNo    ; S no pulsada, comprobamos la N
   jp Inicializacion   ; Reinciamos el juego
PreguntaSalir_CompruebaNo:
   ; Leemos la fila 45 del teclado (Espacio, N, J, H, Y, U, 7, 8)
   ld A, #45
   call LeerFilaTeclado
   bit 6, A    ; N pulsada?
   jp NZ, PreguntaSalir_EsperaRespuesta    ; N no pulsada, volvemos a leer

   ; Restauramos el fondo borrado por el texto y salimos
   ld HL, #C230
   ld A, 16
   call RestauraFondoPantalla
   jp Loop_Repinta