# Project A - commented disassembly

*(También [en español](README.es.md).)*

The commented disassembly of **Project A** (Pony / Ponyca, 1984) for the MSX, a 28,806-byte tape with a BASIC loader and a 28,416-byte machine code game.

- **100 %** of the binary explained: 7,535 bytes of code and 20,881 of named data; not one byte unassigned.
- **51.2 %** of the instructions commented, 323 routines and labels.
- The listing reassembles into the dump **byte for byte** (`make verify`).
- The pirates, the bats and what changes in each stage: [THE ENEMIES](docs/THE-ENEMIES.md). The loader, line by line: [THE LOADER](docs/THE-LOADER.md).
- The boss who dies on his own, the pirates who drop dead and other finds: [SECRETS AND BUGS](docs/SECRETS-AND-BUGS.md).
- Every picture and sound comes from reading the tape or running it on an MSX emulated by us.

The site: <https://antxiko.github.io/ProjectA-disassembly/>
(in Spanish: <https://antxiko.github.io/ProjectA-disassembly/es/>).

## Rebuilding it

The image of the original is not distributed. Put yours in the root as `projecta.cas` (sha1 `90620182...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to its rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
