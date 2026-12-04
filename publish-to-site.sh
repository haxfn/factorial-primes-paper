#!/usr/bin/env sh
# Copy the paper source into the personal website. The site renders the page
# (and paper.pdf) from paper.typ with its typst-html shortcode.
set -eu
SITE=${1:-../haxfn/haxfn.github.io}
D="$SITE/papers/factorial-primes"
mkdir -p "$D/figs"
cp paper.typ refs.yml "$D/"
cp figs/*.svg figs/handwritten.jpg figs/desmos*.png "$D/figs/"
echo "copied to $D; preview with: (cd $SITE && quarto preview papers/factorial-primes/index.qmd)"
