# Computer Networks

## Installation
- This project uses pandoc, make and xelatex.

### Arch Linux
```bash
sudo pacman -S texlive-most pandoc texlive-fontsrecommended texlive-latexextra texlive-xetex ttf-dejavu make
```

### Ubuntu
``` bash
sudo apt update && sudo apt install pandoc texlive-full
```

#### Check Installation
```bash
xelatex --version
pandoc --version
```

## How to Build and get a book
``` bash
make clean all
```

- The book will be located within build dir: `./build/Computer\ Networks.pdf`

## Phases
### Phase 1: Network fundamentals
- Coming soon

### Phase 2: OSI and TCP/IP Models
#### Topics covered:
1. Why network models are needed.
2. The OSI model - all 7 layers.
3. Responsibilities of each OSI layer.
4. Protocols and devices associated with each layer.
5. Data encapsulation and decapsulation.
6. PDUs (bits, frames, packets and segments).
7. TCP/IP model - its layers and responsibilities.
8. Comparing OSI and TCP/IP.