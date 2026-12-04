"""Regenerate the figures of the paper.

    pip install matplotlib numpy scipy
    python3 make_figures.py

Writes figs/log-identity.svg and figs/truncation-error.svg.

G_v(x) = sum_{i<=v} sum_{k<=v} log(p_i) * floor(x / p_i^k) is the truncation of
the identity log n! = sum_i sum_k log(p_i) floor(n / p_i^k) to the first v primes
and exponents k <= v.
"""

from math import floor, log

import matplotlib.pyplot as plt
import numpy as np
from scipy.special import gammaln

PRIMES = [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47, 53, 59, 61]

INK = "#191919"
INK_2 = "#666666"
GRID = "#e6e6e6"
SERIES = ["#257de0", "#f47230", "#00b894"]  # blue, orange, aqua

plt.rcParams.update({
    "font.family": "serif",
    "font.serif": ["CMU Serif", "Latin Modern Roman", "DejaVu Serif"],
    "mathtext.fontset": "cm",
    "font.size": 10,
    "axes.edgecolor": INK_2,
    "axes.labelcolor": INK,
    "xtick.color": INK_2,
    "ytick.color": INK_2,
    "axes.spines.top": False,
    "axes.spines.right": False,
    "axes.grid": True,
    "grid.color": GRID,
    "grid.linewidth": 0.6,
    "svg.fonttype": "path",
    "figure.facecolor": "white",
    "axes.facecolor": "white",
})


def G(v: int, n: int) -> float:
    return sum(log(p) * floor(n / p**k) for p in PRIMES[:v] for k in range(1, v + 1))


def log_identity(path: str, v: int = 12, xmax: int = 20) -> None:
    fig, ax = plt.subplots(figsize=(6.0, 3.4))
    xs = np.linspace(0, xmax, 2000)
    ax.plot(xs, gammaln(xs + 1), color=INK_2, lw=1.4, zorder=2)
    for n in range(xmax):
        y = G(v, n)
        ax.plot([n, n + 1], [y, y], color=SERIES[0], lw=2.2, solid_capstyle="butt", zorder=3)
        ax.plot([n], [y], "o", ms=3.6, color=SERIES[0], zorder=4)
    ax.annotate(r"$\log\,\Gamma(x+1)$", xy=(14.6, gammaln(15.6)), xytext=(10.2, 31),
                color=INK, fontsize=10, arrowprops=dict(arrowstyle="-", color=INK_2, lw=0.7))
    ax.annotate(rf"$G_{{{v}}}(x)$", xy=(17.5, G(v, 17)), xytext=(17.6, 25),
                color=INK, fontsize=10, arrowprops=dict(arrowstyle="-", color=INK_2, lw=0.7))
    ax.set_xlim(0, xmax)
    ax.set_ylim(0, gammaln(xmax + 1) * 1.04)
    ax.set_xticks(range(0, xmax + 1, 2))
    ax.set_xlabel(r"$x$")
    fig.tight_layout()
    fig.savefig(path)
    plt.close(fig)


def truncation_error(path: str, vs=(4, 8, 12), nmax: int = 60) -> None:
    fig, ax = plt.subplots(figsize=(6.0, 3.4))
    ns = np.arange(nmax + 1)
    for v, c in zip(vs, SERIES):
        err = [gammaln(n + 1) - G(v, n) for n in ns]
        ax.step(ns, err, where="post", color=c, lw=2.0, label=rf"$v = {v}$")
        cut = min(PRIMES[v], 2 ** (v + 1))
        ax.plot([cut], [gammaln(cut + 1) - G(v, cut)], "o", ms=5, color=c,
                markeredgecolor="white", markeredgewidth=1.2, zorder=5)
    # direct labels at the right edge
    for v, c in zip(vs, SERIES):
        y = gammaln(nmax + 1) - G(v, nmax)
        ax.text(nmax + 0.8, y, rf"$v={v}$", color=INK, va="center", fontsize=10)
    ax.set_xlim(0, nmax)
    ax.set_ylim(bottom=-1)
    ax.set_xlabel(r"$n$")
    ax.set_ylabel(r"$\log n! - G_v(n)$")
    ax.legend(frameon=False, loc="upper left")
    fig.tight_layout()
    fig.savefig(path)
    plt.close(fig)


if __name__ == "__main__":
    # Sanity check: G_v(n) = log n! exactly for n < min(p_{v+1}, 2^{v+1}).
    for v in (4, 8, 12):
        cut = min(PRIMES[v], 2 ** (v + 1))
        assert all(abs(G(v, n) - gammaln(n + 1)) < 1e-9 for n in range(cut))
        assert abs(G(v, cut) - gammaln(cut + 1)) > 1e-6
    log_identity("figs/log-identity.svg")
    truncation_error("figs/truncation-error.svg")
    print("wrote figs/log-identity.svg, figs/truncation-error.svg")
