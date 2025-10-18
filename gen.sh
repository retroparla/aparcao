#!/usr/bin/bash

PALETA="7,0,2,6,8,9,10,11,12,13,14,15,18,24,25,26"

# Genera el asm correspondiente a los coches
img2cpc -fwp $PALETA -of asm -m 0 -o src/gCoches2H -abn -nt -bn Coche2H -h 28 -w 28 data/coches2H.png
img2cpc -fwp $PALETA -of asm -m 0 -o src/gCoches3H -abn -nt -bn Coche3H -h 28 -w 42 data/coches3H.png

img2cpc -fwp $PALETA -of asm -m 0 -o src/gCoches2V -abn -nt -bn Coche2V -h 56 -w 14 data/coches2V.png
img2cpc -fwp $PALETA -of asm -m 0 -o src/gCoches3V -abn -nt -bn Coche3V -h 84 -w 14 data/coches3V.png

# Sprites del segundo frame de animacion de los vehiculos
img2cpc -fwp $PALETA -of asm -m 0 -o src/gCoches2Hbis -abn -nt -bn Coche2Hbis -h 28 -w 28 data/coches2Hbis.png
img2cpc -fwp $PALETA -of asm -m 0 -o src/gCoches3Hbis -abn -nt -bn Coche3Hbis -h 28 -w 42 data/coches3Hbis.png

img2cpc -fwp $PALETA -of asm -m 0 -o src/gCoches2Vbis -abn -nt -bn Coche2Vbis -h 56 -w 14 data/coches2Vbis.png
img2cpc -fwp $PALETA -of asm -m 0 -o src/gCoches3Vbis -abn -nt -bn Coche3Vbis -h 84 -w 14 data/coches3Vbis.png

# Genera el codigo correspondiente a los indicadores de seleccion
img2cpc -fwp $PALETA -of asm -m 0 -o src/gSeleccion -abn -nt -bn Selec -h 4 -w 2 data/seleccion.png

# Genera el codigo correspondiente a las casillas del tablero
img2cpc -fwp $PALETA -of asm -m 0 -o src/gCasillas -abn -nt -bn Casilla -h 28 -w 14 data/casillas.png

# Genera el codigo correspondiente al borde del tablero
img2cpc -fwp $PALETA -of asm -m 0 -o src/gBordillo -abn -nt -bn Bordillo -h 4 -w 2 data/bordillo.png

# Genera el asm correspondiente a la fuente para letras y numeros
# img2cpc -fwp $PALETA -of asm -m 0 -o src/gFuente -abn -bn Fuente -h 16 -w 8 data/fuente.png
img2cpc -fwp $PALETA -of asm -m 0 -o src/gFuenteMini -abn -bn FuenteMini -h 8 -w 8 data/fuenteMini.png

# Logo
img2cpc -fwp $PALETA -of asm -m 0 -o src/gAparcao -abn -nt -bn Aparcao -h 20 -w 56 data/aparcao.png
# Señal
img2cpc -fwp $PALETA -of asm -m 0 -o src/gFlecha -abn -nt -bn Flecha -h 20 -w 18 data/flecha.png

# img2cpc -fwp $PALETA -of asm -m 0 -o src/gFuenteColores -abn -bn FuenteColores -h 16 -w 8 data/fuenteColores.png

# # Genera el asm correspondiente a los enemigos
# img2cpc -fwp $PALETA -of asm -m 0 -o src/gEnemigos -abn -bn Enemigo -nt -h 16 -w 8 data/enemigos.png

# # Genera el asm correspondiente a los tiles del escenario
# img2cpc -fwp $PALETA -of asm -m 0 -o src/gTiles -abn -bn Tile -h 8 -w 8 data/tiles.png

# # Genera el asm correspondiente a los numeros y caras del marcador
# img2cpc -fwp $PALETA -of asm -m 0 -o src/gMarcador -abn -bn Marcador -h 16 -w 8 data/marcador.png

# # Genera el asm correspondiente al resto de objetos que pueden aparecer
# img2cpc -fwp $PALETA -of asm -m 0 -o src/gObjetos -abn -bn Objeto -h 8 -w 8 data/objetos.png




# Ensambla todo
echo "Ensamblando todo..."
cd src
pasmo main.asm ../aparcao.bin ../aparcao.symbol
echo "Creando imagen DSK..."
cd ..
iDSK aparcao.dsk -n
iDSK aparcao.dsk -i aparcao.bin -e 100 -c 100 -t 1

echo "¡HECHO!"