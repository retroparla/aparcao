; Muestra una cadena de texto terminada en #FF
; HL: posicion de memoria de video donde se muestra
; BC: puntero al inicio de la cadena
; DE: puntero al tileset de la fuente a usar
; COPIA_ALTO: altura de las letras
PintaTexto:
   ld A, (BC)     ; Letra en BC
   cp #FF
   ret Z          ; Fin de cadena

   sub 54

   push DE
   push BC
   push HL
   push HL

   ex DE, HL
   ld B, 0
   ld C, A
   add HL, BC     ; HL = FuenteTileSet + A*2
   add HL, BC

   ld A, (HL)     ; Sacamos la direccion del grafico de la letra
   ld E, A
   inc HL
   ld A, (HL)
   ld D, A        ; DE apunta al grafico de la letra

   pop HL        ;
   ld BC, #7FC ; #800-ancho
   ld A, 8
   ld (COPIA_ALTO), A
   ld A, 4    ; Ancho
   ld (COPIA_ANCHO), A
   call PintaBloqueMask

   pop HL
   pop BC
   pop DE
   inc BC         ; Siguiente letra
   inc HL         ; Posicion en pantalla de la siguiente letra
   inc HL
   inc HL
   inc HL   
   ;inc HL
   jr PintaTexto


