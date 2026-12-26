# La Aventura Espacial - commented disassembly

*(También [en español](README.es.md).)*

The commented disassembly of **La Aventura Espacial** (Aventuras AD / Dinamic, 1990) for the MSX, a two-sided tape.

- **100 %** of the binary explained: 8,924 bytes of code and 78,187 of named data; not one byte unassigned.
- **42.3 %** of the instructions commented, 696 routines and labels.
- The listing reassembles into the dump **byte for byte** (`make verify`).
- **A map of each part to move around**, with every screen: [PART ONE](https://antxiko.github.io/LaAventuraEspacial-disassembly/PART-ONE.html) and [PART TWO](https://antxiko.github.io/LaAventuraEspacial-disassembly/PART-TWO.html).
- The whole solution, played order by order by the tests: [THE SOLUTION](docs/THE-SOLUTION.md), and what [THE ACRONYMS](docs/THE-ACRONYMS.md) mean.
- **The sound has been broken from the start.** What it sounds like and what it should sound like: [THE SOUND](docs/THE-SOUND.md).
- Every picture comes from running the tape on our own emulator.

The site: <https://antxiko.github.io/LaAventuraEspacial-disassembly/>
(in Spanish: <https://antxiko.github.io/LaAventuraEspacial-disassembly/es/>).

## Rebuilding it

The image of the original is not distributed. Put yours in the root as `avespacial_a.tsx` (sha1 `9a71e714...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to its rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
