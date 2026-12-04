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
| `index.qmd` | Page for the personal website (this repo is a submodule there) |
| `make_figures.py` | Regenerates `figs/log-identity.svg` and `figs/truncation-error.svg` |
| `figs/` | Figures, including the original 2018 handwritten page and Desmos screenshots |

## Building

```sh
typst compile paper.typ            # or: quarto typst compile paper.typ
pip install matplotlib numpy scipy
python3 make_figures.py
```

## Web version

This repository is the submodule `papers/factorial-primes` of the personal
website. There, `index.qmd` calls the site's `typst-html` Quarto shortcode,
which compiles `paper.typ` with Typst's HTML export (MathML) and links the
committed `paper.pdf`. Rules guarded by `target() == "html"` in `paper.typ`
add equation numbers, the abstract box and theorem classes for the web and
leave the PDF unchanged.

After changing the paper: rebuild `paper.pdf`, commit and push here, then in
the site run `git submodule update --remote papers/factorial-primes` and
commit the new pointer.
