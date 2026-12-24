# Project A - desensamblado comentado

*(Also [in English](README.md).)*

El desensamblado comentado de **Project A** (Pony / Ponyca, 1984) para MSX, una cinta de 28.806 bytes con un cargador en BASIC y un juego de 28.416 bytes en código máquina.

- **100 %** del binario explicado: 7.535 bytes de código y 20.881 de datos con nombre; ni un byte sin asignar.
- **51,2 %** de las instrucciones comentadas, 323 rutinas y etiquetas.
- El listado reensambla en el volcado **byte a byte** (`make verify`).
- Los piratas, los murciélagos y lo que cambia en cada fase: [LOS ENEMIGOS](docs/es/LOS-ENEMIGOS.md). El cargador, línea a línea: [EL CARGADOR](docs/es/EL-CARGADOR.md).
- El jefe que se muere solo, los piratas que caen muertos y otros hallazgos: [SECRETOS Y FALLOS](docs/es/SECRETOS-Y-FALLOS.md).
- Cada imagen y cada sonido sale de leer la cinta o de ejecutarla en un MSX emulado por nosotros.

La web: <https://antxiko.github.io/ProjectA-disassembly/es/>
(en inglés: <https://antxiko.github.io/ProjectA-disassembly/>).

## Rehacerlo

La imagen del original no se distribuye. Pon la tuya en la raíz como `projecta.cas` (sha1 `90620182...`) y ejecuta `make`. Los detalles están en [POR DENTRO](docs/es/POR-DENTRO.md).

## Legal

El juego es de sus titulares. La licencia de `LICENSE` cubre solo las herramientas, los comentarios, el análisis y la documentación. Lee [AVISO-LEGAL.md](AVISO-LEGAL.md).
