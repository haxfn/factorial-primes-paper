# The prime factorisation of n! and a logarithmic identity over the primes

An expository note by Vishal P. It derives Legendre's formula by counting multiples of prime powers, writes
log n! = Σᵢ Σₖ log pᵢ ⌊n/pᵢᵏ⌋, describes exactly what a finite numerical check of that identity shows, and
discusses whether the relation can be turned around to say something about the primes.

The argument was first written by hand in 2018. The first commit of this repository keeps that original
transcription; the current files are the 2026 revision.

## Files

| File | Contents |
|---|---|
| `paper.typ`, `refs.yml` | Typst source of the paper (PDF) |
| `paper.pdf` | Compiled paper |
| `paper.qmd`, `refs.bib` | Quarto web version for the personal site; keep in sync with `paper.typ` |
| `make_figures.py` | Regenerates `figs/log-identity.svg` and `figs/truncation-error.svg` |
| `figs/` | Figures, including the original 2018 handwritten page and Desmos screenshots |

## Building

```sh
typst compile paper.typ            # or: quarto typst compile paper.typ
pip install matplotlib numpy scipy
python3 make_figures.py
```

## Web version

Copy into the site as `papers/factorial-primes/`:

```sh
D=../haxfn/haxfn.github.io/papers/factorial-primes
mkdir -p $D/figs
cp paper.qmd $D/index.qmd
cp refs.bib paper.pdf $D/
cp figs/*.svg figs/handwritten.jpg figs/desmos*.png $D/figs/
```
