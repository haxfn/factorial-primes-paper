// =====================================================================
//  The prime factorisation of n! and a logarithmic identity over the primes
//  Compile:  typst compile paper.typ      (or: quarto typst compile paper.typ)
//  Needs refs.yml and figs/ next to this file.  Figures: make_figures.py
// =====================================================================

#let title-text = [The Prime Factorisation of $n!$ and a Logarithmic Identity over the Primes]
#let author-name = "Vishal P"
#let author-email = "313vishalp@gmail.com"

#set document(
  title: "The Prime Factorisation of n! and a Logarithmic Identity over the Primes",
  author: author-name,
  keywords: ("factorial", "Legendre's formula", "prime factorisation", "Chebyshev function"),
)

#set page(
  paper: "a4",
  margin: (x: 2.6cm, top: 2.7cm, bottom: 2.7cm),
  numbering: "1",
)
#set text(font: "New Computer Modern", size: 11pt, lang: "en", region: "gb")
#set par(justify: true, leading: 0.62em, spacing: 0.95em)
#set heading(numbering: "1.1")
#show heading.where(level: 1): it => block(above: 1.6em, below: 0.9em, text(size: 12.5pt, weight: "bold", it))
#show heading.where(level: 2): it => block(above: 1.3em, below: 0.7em, text(size: 11pt, weight: "bold", it))
#set math.equation(numbering: "(1)", supplement: [Eq.])
#show link: set text(fill: rgb("#1a4f9c"))
#set figure(gap: 0.8em)
#show figure.caption: set text(size: 9.5pt)
#set quote(block: true)
#show quote: set pad(x: 1.5em)

// ---------------------------------------------------------------------
//  Theorem-like environments (one shared counter)
// ---------------------------------------------------------------------
#show figure.where(kind: "thm"): it => context {
  let head = [*#it.supplement #it.counter.display(it.numbering).*#if it.caption != none [ (#it.caption.body).]]
  if target() == "html" {
    html.elem("div", attrs: (class: "thm " + lower(it.supplement.text)))[#head #it.body]
  } else {
    block(width: 100%, above: 1.1em, below: 1.1em, breakable: true)[
      #set align(left)
      #head #it.body
    ]
  }
}
#let thm-env(supplement, italic: true) = (title: none, body) => figure(
  kind: "thm",
  supplement: supplement,
  numbering: "1",
  outlined: false,
  caption: title,
  // In HTML the italics come from CSS, since <em> must not wrap block elements.
  if italic { context if target() == "html" { body } else { emph(body) } } else { body },
)
#let theorem = thm-env([Theorem])
#let corollary = thm-env([Corollary])
#let remark = thm-env([Remark], italic: false)
#let proof(body) = context {
  if target() == "html" {
    html.elem("div", attrs: (class: "proof"))[_Proof._ #body #html.elem("span", attrs: (class: "qed"))[□]]
  } else {
    block(width: 100%, above: 0.8em, below: 1.1em)[_Proof._ #body #h(1fr) $square$]
  }
}

// ---------------------------------------------------------------------
//  HTML export (website, via `typst compile --features html`).
//  These rules only apply when target() == "html"; the PDF is unaffected.
// ---------------------------------------------------------------------
#show math.equation.where(block: true): it => context {
  if target() == "html" and it.numbering != none {
    html.elem("div", attrs: (class: "equation"), {
      it
      html.elem("span", attrs: (class: "eq-number"), counter(math.equation).display(it.numbering))
    })
  } else { it }
}

// ---------------------------------------------------------------------
//  Title block and abstract
//  (In HTML the page title, author and date come from the Quarto page.)
// ---------------------------------------------------------------------
#let abstract = [
  *Abstract.* We give a short, self-contained derivation of the prime factorisation of $n!$ by counting multiples of prime powers, and use it to write $log n!$ as a double sum over the primes $p_i$ and exponents $k$, namely $log n! = sum_i sum_k log p_i floor(n slash p_i^k)$. The exponent formula is due to Legendre and the logarithmic identity is classical; the aim of this note is an elementary exposition, an exact description of what a finite numerical check of the identity does and does not show, and a discussion of the question that motivated it: whether a relation between factorials and the prime sequence can be turned around to say something about the primes themselves.

  #v(0.4em)
  *Keywords:* factorial, Legendre's formula, prime factorisation, Chebyshev function. \
  *MSC 2020:* 11A41 (primary); 11A51, 11B65, 11N05.
]

#context if target() == "html" {
  html.elem("div", attrs: (class: "abstract"), abstract)
} else [
  #align(center)[
    #v(0.5em)
    #text(size: 17pt, weight: "bold")[#title-text]

    #v(1.1em)
    #text(size: 12pt)[#author-name]

    #v(0.3em)
    #text(size: 10pt)[#link("mailto:" + author-email)[#author-email]]

    #v(0.3em)
    #text(size: 10pt)[December 2026]
  ]

  #v(1.2em)

  #align(center)[
    #block(width: 88%)[
      #set align(left)
      #text(size: 10pt, abstract)
    ]
  ]

  #v(0.8em)
]

// =====================================================================
= Introduction <sec-intro>

Prime numbers are not an easy nut. A reductionist approach, which tries to build the primes out of simpler arithmetic data, has so far not produced a short closed-form analytic expression for the $n$-th prime. The difficulty is captured by a remark commonly attributed to Euler (quoted, for example, in @simmons):

#quote[
  Mathematicians have tried in vain to this day to discover some order in the sequence of prime numbers, and we have reason to believe that it is a mystery into which the human mind will never penetrate.
]

The motivation for this note was philosophical as well as mathematical: to look for an underlying structure that might serve as a basis for understanding natural laws. As the author put it when first working on the problem:

#quote[
  Universality is what intelligence of whatever nature seeks. Primes hold it.
]

Here we study the most elementary bridge between multiplication and the primes, the factorial $n!$. By counting multiples of prime powers we read off the exponent of every prime in $n!$ (@thm-leg), obtain the prime factorisation of $n!$ (@cor-fact) and, taking logarithms, an identity expressing $log n!$ as a double sum over primes and exponents (@cor-log). @sec-num illustrates the identity numerically and states exactly what the illustration shows, and @sec-open discusses the questions that motivated the work.

*Origin and scope.* The argument was first worked out by the author in 2018, as the second of a series of elementary notes, without knowledge of Legendre's formula; the original handwritten derivation is reproduced in @app-original. The connection with Legendre's classical result @legendre1808 (see also @hardywright) became clear only while preparing the present version, written in 2026. We therefore make no claim of novelty for any of the identities below. The contribution is expository: a careful derivation, a precise account of the numerical check, and the open-ended questions of @sec-open, which preserve the original motivation of the investigation.

// =====================================================================
= Notation <sec-notation>

Throughout, $n$ is a positive integer unless stated otherwise.

- $p_i$ denotes the $i$-th prime, so $p_1 = 2$, $p_2 = 3$, $p_3 = 5$, and so on. (The original 2018 notes write $pi(i)$ for $p_i$; we avoid this because $pi(x)$ conventionally denotes the prime-counting function.)
- $floor(x)$ is the largest integer not exceeding $x$, e.g. $floor(12.5) = 12$.
- $n! = n (n-1) dots.c 2 dot 1 = product_(m=1)^n m$, with $0! = 1$.
- For a prime $p$ and a positive integer $m$, $v_p (m)$ is the exponent of $p$ in the prime factorisation of $m$, that is, the largest $e >= 0$ with $p^e divides m$.
- $E(i, n) := v_(p_i) (n!)$ is the exponent of $p_i$ in $n!$.
- $log$ is the natural logarithm.

// =====================================================================
= The exponent of a prime in $n!$ <sec-exp>

== An example: the exponent of 2 in $100!$ <sec-example>

Write $100! = 100 dot 99 dot 98 dots.c 3 dot 2 dot 1$ and ask for the exponent of the first prime, $p_1 = 2$. Sort the factors into categories according to the powers of 2 that divide them (@tab-example).

#figure(
  table(
    columns: 3,
    align: (center, left, center),
    stroke: (x: none, y: 0.4pt),
    inset: (x: 8pt, y: 5pt),
    [*$k$*], [*Multiples of $2^k$ in ${1, dots, 100}$*], [*Count $floor(100 slash 2^k)$*],
    [1], [$2, 4, 6, 8, 10, dots, 94, 96, 98, 100$], [50],
    [2], [$4, 8, 12, 16, dots, 92, 96, 100$], [25],
    [3], [$8, 16, 24, dots, 88, 96$], [12],
    [4], [$16, 32, 48, 64, 80, 96$], [6],
    [5], [$32, 64, 96$], [3],
    [6], [$64$], [1],
    [$>= 7$], [none], [0],
  ),
  caption: [Multiples of powers of 2 up to 100.],
) <tab-example>

To collect all the factors of 2 we remove them category by category. First we remove one factor 2 from each of the 50 even numbers. The numbers that still contain a factor 2 are exactly the multiples of 4, and we remove a second factor 2 from each of these 25 numbers. Then we remove a third factor from the 12 multiples of 8, and so on. Each factor 2 of each number is removed exactly once, so
$ v_2 (100!) = 50 + 25 + 12 + 6 + 3 + 1 = 97. $

== The general statement

#theorem(title: [Legendre])[
  Let $p$ be a prime and $n >= 1$ an integer. Then
  $ v_p (n!) = sum_(k=1)^oo floor(n / p^k). $ <eq-leg>
  The sum is finite, since $floor(n slash p^k) = 0$ as soon as $p^k > n$.
] <thm-leg>

#proof[
  Since $n! = product_(m=1)^n m$ and $v_p (a b) = v_p (a) + v_p (b)$ for a prime $p$, we have $v_p (n!) = sum_(m=1)^n v_p (m)$. For a positive integer $m$, $p^k divides m$ holds if and only if $k <= v_p (m)$, so $v_p (m)$ is the number of $k >= 1$ with $p^k divides m$. Exchanging the order of counting,
  $ v_p (n!) = sum_(m=1)^n \#{k >= 1 : p^k divides m} = sum_(k=1)^oo \#{m in {1, dots, n} : p^k divides m}. $
  The multiples of $p^k$ in ${1, dots, n}$ are $p^k, 2 p^k, dots, floor(n slash p^k) p^k$, so the inner count is $floor(n slash p^k)$.
]

The proof is the counting argument of @sec-example in general form: $floor(n slash p)$ counts the multiples of $p$, from which one factor $p$ is taken; $floor(n slash p^2)$ counts those from which a second factor is taken; and in general $floor(n slash p^k)$ counts the factors of $n!$ from which a $k$-th factor $p$ is taken.

#remark[
  The hypothesis that $p$ is prime is essential, and the 2018 notes already record that the argument "holds only if $pi(i)$ is prime". It enters through the additivity $v_p (a b) = v_p (a) + v_p (b)$. For a composite modulus the analogous sum fails: the largest $e$ with $4^e divides 8!$ is $3$ (as $8! = 40320 = 2^7 dot 315$), whereas $floor(8 slash 4) + floor(8 slash 16) = 2$.
]

// =====================================================================
= Factorisation of $n!$ and the logarithmic form <sec-fact>

By @thm-leg, $E(i, n) = sum_(k>=1) floor(n slash p_i^k)$, and $E(i, n) = 0$ whenever $p_i > n$.

#corollary(title: [Prime factorisation of $n!$])[
  $ n! = 2^(E(1,n)) dot 3^(E(2,n)) dot 5^(E(3,n)) dots.c = product_(i=1)^oo p_i^(E(i,n)) = product_(i=1)^oo p_i^(sum_(k=1)^oo floor(n slash p_i^k)), $ <eq-fact>
  where all but finitely many factors equal $1$ (those with $p_i > n$).
] <cor-fact>

#proof[
  By the fundamental theorem of arithmetic, $n! = product_i p_i^(v_(p_i) (n!))$, and $v_(p_i) (n!) = E(i, n)$ is given by @thm-leg.
]

#corollary[
  $ log n! = sum_(i=1)^oo E(i, n) log p_i = sum_(i=1)^oo sum_(k=1)^oo log p_i floor(n / p_i^k). $ <eq-log>
  Only finitely many terms are non-zero, namely those with $p_i^k <= n$.
] <cor-log>

#proof[
  Take logarithms in @eq-fact. The logarithm of a finite product is the sum of the logarithms, and $log p_i$ does not depend on $k$, so it can be moved inside the inner sum.
]

#remark[
  Let $Lambda$ be the von Mangoldt function, $Lambda(m) = log p$ if $m = p^k$ for a prime $p$ and some $k >= 1$, and $Lambda(m) = 0$ otherwise, and let $psi(x) = sum_(m <= x) Lambda(m)$ be the Chebyshev function. Grouping the terms of @eq-log by $m = p_i^k$ gives
  $ log n! = sum_(m <= n) Lambda(m) floor(n / m), $ <eq-mangoldt>
  and since $floor(n slash m)$ counts the integers $j >= 1$ with $j m <= n$, exchanging the order of summation yields
  $ log n! = sum_(j=1)^n psi(n / j). $ <eq-cheb>
  This is the classical starting point for Chebyshev's estimates; see @apostol[Ch. 4].
] <rem-cheb>

// =====================================================================
= Numerical illustration <sec-num>

For a positive integer $v$ define, for real $x >= 0$,
$ F_v (x) = product_(i=1)^v p_i^(sum_(k=1)^v floor(x slash p_i^k)), quad G_v (x) = log F_v (x) = sum_(i=1)^v sum_(k=1)^v log p_i floor(x / p_i^k). $
These are the truncations of @eq-fact and @eq-log to the first $v$ primes and to exponents $k <= v$. The original 2018 check used Desmos with $v = 12$ and the list of primes $2, 3, dots, 37$ (@app-original); the figures here are regenerated from the same definitions.

Two facts determine what such a plot can show.

+ Since $floor(x slash m) = floor(floor(x) slash m)$ for every positive integer $m$, we have $G_v (x) = G_v (floor(x))$. Thus $G_v$ is a step function, constant on each interval $[n, n+1)$, while the comparison curve $log Gamma(x+1)$ is the continuous interpolation of $log n!$. The two can only be compared at integers.
+ Let $c_v = min(p_(v+1), 2^(v+1))$. If $n < c_v$, then every prime $p_i <= n$ has $i <= v$, and $p_i^k > n$ for every $k > v$, so no non-zero term of @eq-log is omitted and $G_v (n) = log n!$ exactly. At $n = c_v$ a term is missing: the factor $p_(v+1)$ or the factor $2^(v+1)$. For $v = 12$ we have $c_(12) = p_(13) = 41$, so $G_(12)(n) = log n!$ for $0 <= n <= 40$, and $G_(12)(41) = log 41! - log 41$.

@fig-log shows the agreement on $0 <= x <= 20$; every step starts on the curve. @fig-trunc shows the truncation error $log n! - G_v (n)$ for $v = 4, 8, 12$. It vanishes identically for $n < c_v$ ($c_4 = 11$, $c_8 = 23$, $c_(12) = 41$) and from there on increases by $log p$ at each missing prime power $p^k$. For any fixed $x$ the error is zero once $v$ is large enough.

The figures are illustrations of @cor-fact and @cor-log, not additional evidence for them: by fact 2, agreement on $n < c_v$ is guaranteed by the proof, and the plots serve as a check that the formulas have been transcribed correctly.

#figure(
  image("figs/log-identity.svg", width: 88%),
  caption: [The truncated sum $G_(12)(x)$ (blue steps; dots mark the integer points) against $log Gamma(x+1)$, which equals $log n!$ at integers $x = n$.],
) <fig-log>

#figure(
  image("figs/truncation-error.svg", width: 88%),
  caption: [Truncation error $log n! - G_v (n)$ for $v = 4, 8, 12$. The error is zero for $n < c_v = min(p_(v+1), 2^(v+1))$; the first non-zero value is marked with a dot.],
) <fig-trunc>

// =====================================================================
= Remarks and open questions <sec-open>

The questions below were raised in the 2018 notes. We record what is known about each and what remains open from the author's point of view.

*Inverting the identity.* The original aim was to turn @eq-log around: to use the explicitly known left-hand side $log n!$ to obtain an exact or approximate expression for $p_i$. The author did not know how to do this in 2018, and @eq-log does not by itself give such a formula. It does, however, determine the primes completely. By the Möbius inversion formula for sums of the form $sum_(j <= x) f(x slash j)$ @apostol[Thm. 2.22], @eq-cheb, extended to real $x$ by writing $log floor(x)!$ on the left, inverts to
$ psi(x) = sum_(j <= x) mu(j) log floor(x / j)!, $ <eq-inverse>
where $mu$ is the Möbius function. Since $psi$ jumps by $log p$ exactly at the prime powers $p^k$, @eq-inverse recovers every prime from factorials alone. It is an exact identity but not a closed form: the signs of $mu(j)$ cause heavy cancellation, and extracting the size of $p_i$ from it is as hard as the original problem. The useful approximate information comes from inequalities instead. Combining @eq-cheb with Stirling's formula for $log n!$, Chebyshev showed that $psi(x) asymp x$, which in turn gives $p_i asymp i log i$ @apostol[Ch. 4]. In this sense the relation between factorials and the prime sequence has been "turned around", although only to within constant factors. Whether a sharper or more explicit inversion exists is the question that remains open for the author.

*Sums to integrals.* A heuristic idea from the 2018 notes is to replace the sum over $i$ by an integral and to differentiate both sides with respect to $n$. Because $floor(dot)$ is a step function, such an argument needs smoothing. A rigorous counterpart replaces $floor(n slash m)$ by $n slash m + O(1)$ in @eq-mangoldt. Together with Stirling's formula and Chebyshev's bound $psi(n) = O(n)$ this gives $sum_(m <= n) Lambda(m) slash m = log n + O(1)$, from which Mertens' estimate $sum_(p <= x) (log p) slash p = log x + O(1)$ follows @apostol[Thm. 4.10]. Pushing the "differentiate both sides" idea further leads to the analytic methods of the prime number theorem.

*Non-integral and complex $n$.* We considered only integer $n$; for real $x >= 0$ the right-hand side of @eq-log depends only on $floor(x)$. The left-hand side extends naturally to complex arguments through $log Gamma$, but the right-hand side does not, since $floor(dot)$ has no natural complex extension. The author asked in 2018 what the primes mean in relation to complex numbers. The classical setting in which they meet is the Euler product $zeta(s) = product_p (1 - p^(-s))^(-1)$ for $"Re" s > 1$, whose logarithmic derivative is $-zeta'(s) slash zeta(s) = sum_m Lambda(m) m^(-s)$, a Dirichlet series with the same coefficients $Lambda(m)$ as @eq-mangoldt @apostol[Ch. 11].

// =====================================================================
#counter(heading).update(0)
#set heading(numbering: "A.1", supplement: [Appendix])

= Original 2018 material <app-original>

The handwritten page in @fig-handwritten is the original derivation of @thm-leg. In it, $pi(i)$ denotes the $i$-th prime and $[x]$ the floor of $x$. On the third row the count of multiples of $2^3$ is obtained as $104 slash 8 - 1 = 12$, which equals $floor(100 slash 8)$.

#figure(
  image("figs/handwritten.jpg", width: 80%),
  caption: [The original handwritten derivation (2018).],
) <fig-handwritten>

@fig-desmos1 and @fig-desmos2 are the original Desmos checks, with $v = 12$ and $L$ the list of the first 12 primes. The note "This confirms the derivation" in @fig-desmos2 is from the original; see @sec-num for what such a plot does and does not establish. Desmos evaluates $x!$ at non-integer and negative $x$ through the gamma function, which accounts for the oscillating curve at $x < 0$.

#figure(
  image("figs/desmos1.png", width: 88%),
  caption: [Original Desmos plot of $F_(12)(x)$ (red steps) against $x!$ (black curve).],
) <fig-desmos1>

#figure(
  image("figs/desmos2.png", width: 80%),
  caption: [Original Desmos plot of $G_(12)(x)$ (purple steps) against $ln(x!)$ (green curve).],
) <fig-desmos2>

= Other Desmos graphs by the author <app-desmos>

The following interactive graphs, unrelated to the topic of this note, were listed in the original notes:

+ Heisenberg's uncertainty due to error in wavelengths: #link("https://www.desmos.com/calculator/x8qxa7h3xk")
+ Mandelbrot curves in the real plane: #link("https://www.desmos.com/calculator/ymy2ysbbw0")
+ Electric fields in 2D: #link("https://www.desmos.com/calculator/qqn9lwngww")
+ Van der Waals compressibility factor: #link("https://www.desmos.com/calculator/wnpawvkiib")
+ Refresh animation domains: #link("https://www.desmos.com/calculator/hqblbt2xmw")

#bibliography("refs.yml", title: "References", style: "springer-mathphys")
