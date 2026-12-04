// =====================================================================
//  The prime factorisation of n! and a logarithmic identity over primes
//  Typst source, single file.  Compile: typst compile factorial_primes.typ
//  Needs refs.yml and figs/desmos1.png, figs/desmos2.png in the same folder.
// =====================================================================

#let title-text = "The Prime Factorisation of n factorial and a Logarithmic Identity over the Primes"

#set document(
  title: title-text,
  author: "Vishal P",
  keywords: ("factorial", "Legendre's formula", "prime factorisation", "primes"),
)

#set page(
  paper: "a4",
  margin: (x: 2.6cm, top: 2.7cm, bottom: 2.7cm),
  numbering: "1",
)
#set text(font: "New Computer Modern", size: 11pt, lang: "en")
#set par(justify: true, leading: 0.62em, spacing: 0.95em)
#set heading(numbering: "1.1")
#show heading.where(level: 1): it => block(above: 1.6em, below: 0.9em, text(size: 12.5pt, weight: "bold", it))
#show heading.where(level: 2): it => block(above: 1.3em, below: 0.7em, text(size: 11pt, weight: "bold", it))
#set math.equation(numbering: "(1)", supplement: [Eq.])
#show link: set text(fill: rgb("#1a4f9c"))
#set figure(gap: 0.8em)
#show figure.where(kind: image): set figure(supplement: [Figure])
#show figure.caption: set text(size: 9.5pt)

// ---------------------------------------------------------------------
//  Theorem-like environments (one shared counter, kind "thm")
// ---------------------------------------------------------------------
#show figure.where(kind: "thm"): it => block(width: 100%, above: 1.1em, below: 1.1em, breakable: true)[
  #set align(left)
  *#it.supplement #context it.counter.display(it.numbering).*#if it.caption != none [ (#it.caption.body).] #it.body
]
#let thm-env(supplement, italic: true) = (title: none, body) => figure(
  kind: "thm",
  supplement: supplement,
  numbering: "1",
  outlined: false,
  caption: title,
  if italic { emph(body) } else { body },
)
#let theorem = thm-env([Theorem])
#let corollary = thm-env([Corollary])
#let lemma = thm-env([Lemma])
#let remark = thm-env([Remark], italic: false)
#let example = thm-env([Example], italic: false)
#let proof(body) = block(width: 100%, above: 0.8em, below: 1.1em)[_Proof._ #body #h(1fr) $square$]

// ---------------------------------------------------------------------
//  Title block
// ---------------------------------------------------------------------
#align(center)[
  #v(0.5em)
  #text(size: 17pt, weight: "bold")[#title-text]

  #v(1.1em)
  #text(size: 12pt)[Vishal P]

  #v(0.3em)
  // Add affiliation here if desired.
  #text(size: 10pt)[#link("mailto:313vishalp@gmail.com")[313vishalp\@gmail.com]]

  #v(0.3em)
  #text(size: 10pt)[#datetime.today().display("[month repr:long] [year]")]
]

#v(1.2em)

#align(center)[
  #block(width: 88%)[
    #set align(left)
    #set par(justify: true)
    #text(size: 10pt)[
      *Abstract.* We give a short, self-contained derivation of the prime factorisation of $n!$ by counting multiples of prime powers, and use it to write $log n!$ as a double sum over the primes $p_i$ and exponents $k$, namely $log n! = sum_i sum_k log p_i floor(n / p_i^k)$. The exponent formula is due to Legendre; the aim here is an elementary exposition, a numerical illustration of the identity with plots, and a discussion of open-ended questions, in particular whether such a relation between factorials and the prime sequence can be inverted to say something about the $p_i$ themselves.

      #v(0.4em)
      *Keywords:* factorial, Legendre's formula, prime factorisation, prime sequence. \
      *MSC 2020:* 11A41 (primary); 11B65, 11N05.
    ]
  ]
]

#v(0.8em)

// =====================================================================
= Introduction <sec-intro>

Prime numbers are not an easy nut. A reductionist view, which tries to build the primes out of simpler arithmetic data, has so far not produced a short closed-form analytic expression for the $n$-th prime. Euler put the difficulty as follows (as quoted in @zagier):

#quote(block: true)[
  Mathematicians have tried in vain to this day to discover some order in the sequence of prime numbers, and we have reason to believe that it is a mystery into which the human mind will never penetrate.
]

The motivation was philosophical as well as mathematical: to seek
underlying structures that might offer a basis for understanding
the laws of nature. As the author wrote in 2018:

#quote(block: true)[
  Universality is what intelligence of whatever nature seeks.
  Primes hold it.
]

In this note we look at the most elementary bridge between
multiplication and the primes: the factorial $n!$. By counting multiples of prime powers we read off the exponent of every prime in $n!$ (@thm-leg), obtain the prime factorisation of $n!$ (@cor-fact), and, taking logarithms, an identity expressing $log n!$ as a double sum over primes and exponents (@cor-log). We illustrate the identity numerically in @sec-num and collect questions we could not resolve in @sec-open.

The exponent formula is due to Legendre @legendre1808 (see also @hardywright), and we make no claim of novelty for it; the contribution of this note is expository: an explicit derivation, the logarithmic form, a numerical illustration, and the questions in @sec-open.

// NEW: preserve the intellectual history of the 2018 paper.
The underlying argument was first developed by the author in 2018, without knowledge of Legendre's formula. The present note, written in 2026, gives that earlier line of thought a formalized treatment. The connection with Legendre's classical result became clear only during the preparation of this exposition. The questions at the end, particularly whether the resulting identity can be inverted to obtain information about the primes, preserve the original motivation for the investigation.

// NEW: preserve the original "turn it around" motivation.
The questions at the end of this note, especially whether the resulting identity can be inverted to obtain information about the sequence $(p_i)$, are retained from that original exploration.

// =====================================================================
= Notation <sec-notation>

Throughout, $n$ is a positive integer unless stated otherwise.

- $p_i$ denotes the $i$-th prime, so $p_1 = 2$, $p_2 = 3$, $p_3 = 5$, and so on.
- $floor(x)$ is $x$ rounded down, e.g. $floor(12.5) = 12$.
- $n! = n (n-1) dots.c 2 dot 1 = product_(m=1)^n m$ is the factorial of $n$.
- $product_(i=1)^K f(i)$ is the product of $f(i)$ for $i = 1, dots, K$, and likewise for sums.
- For a prime $p$ and a positive integer $m$, $v_p (m)$ is the exponent of $p$ in the prime factorisation of $m$, that is, the largest $e$ with $p^e divides m$.
- $E(i, n) := v_(p_i) (n!)$ is the exponent of $p_i$ in $n!$.
- $log$ is the natural logarithm.

// =====================================================================
= The exponent of a prime in $n!$ <sec-exp>

== An example: the exponent of 2 in $100!$ <sec-example>

Write $100! = 100 dot 99 dot 98 dots.c 3 dot 2 dot 1$ and ask for the exponent of the first prime, $p_1 = 2$. Sort the factors into categories according to the powers of 2 that divide them:

#figure(
  table(
    columns: 4,
    align: (center, left, left, center),
    stroke: (x: none, y: 0.4pt),
    inset: (x: 8pt, y: 5pt),
    [*$k$*], [*Multiples of $2^k$ in $[1, 100]$*], [*Count*], [*$floor(100 / 2^k)$*],
    [1], [$2, 4, 6, 8, 10, 12, 14, 16, 18, dots, 90, 92, 94, 96, 98, 100$], [$100 / 2 = 50$], [50],
    [2], [$4, 8, 12, 16, dots, 92, 96, 100$], [$100 / 4 = 25$], [25],
    [3], [$8, 16, dots, 96$], [$100 / 8 = 12$], [12],
    [4], [$16, 32, 48, 64, 80, 96$], [6], [6],
    [5], [$32, 64, 96$], [3], [3],
    [6], [$64$], [1], [1],
    [$>= 7$], [none], [0], [0],
  ),
  caption: [Multiples of powers of 2 up to 100. The counts $50, 25, 12, 6, 3, 1$ are $floor(100 / 2^k)$.],
  kind: table,
  supplement: [Table],
)

To collect all the factors of 2 we remove them category by category. First we remove one factor 2 from each of the 50 even numbers. The numbers that still contain a factor 2 are exactly the multiples of 4 (25 of them), and we remove a second factor 2 from each. Then we remove a third factor from the 12 multiples of 8, and so on. Each factor 2 of each number is removed exactly once, so the total is
$ v_2 (100!) = 50 + 25 + 12 + 6 + 3 + 1 = 97. $

== The general statement

#theorem(title: [Legendre])[
  Let $p$ be a prime and $n >= 1$ an integer. Then
  $ v_p (n!) = sum_(k=1)^oo floor(n / p^k). $ <eq-leg>
  The sum is finite, since $floor(n / p^k) = 0$ as soon as $p^k > n$.
] <thm-leg>

#proof[
  Since $n! = product_(m=1)^n m$ and $v_p (a b) = v_p (a) + v_p (b)$ for a prime $p$, we have $v_p (n!) = sum_(m=1)^n v_p (m)$. For a positive integer $m$ we have $p^k divides m$ if and only if $k <= v_p (m)$, so $v_p (m)$ is the number of $k >= 1$ with $p^k divides m$. Therefore
  $ v_p (n!) = sum_(m=1)^n abs({k >= 1 : p^k divides m}) = sum_(k=1)^oo abs({m in {1, dots, n} : p^k divides m}). $
  The multiples of $p^k$ in $\{1, dots, n\}$ are $p^k, 2 p^k, dots, floor(n / p^k) p^k$, so the inner count is $floor(n / p^k)$.
]

The proof is the counting argument of @sec-example in general form: $floor(n / p)$ counts the multiples of $p$, from which one factor $p$ is taken; $floor(n / p^2)$ counts those from which a second factor is taken; and in general the term $floor(n / p^k)$ counts the factors of $n!$ from which a $k$-th factor $p$ is taken.

#remark[
  The hypothesis that $p$ is prime is essential, because it is used in the additivity $v_p (a b) = v_p (a) + v_p (b)$. For a composite modulus the analogous sum fails: the largest $e$ with $4^e divides 8!$ is $3$ (as $8! = 40320 = 64 dot 630$), whereas $floor(8 / 4) + floor(8 / 16) = 2$.
]

// =====================================================================
= Factorisation of $n!$ and the logarithmic form <sec-fact>

By @thm-leg, $E(i, n) = sum_(k=1)^oo floor(n / p_i^k)$, and $E(i, n) = 0$ whenever $p_i > n$.

#corollary(title: [Prime factorisation of $n!$])[
  $ n! = 2^(E(1,n)) dot 3^(E(2,n)) dot 5^(E(3,n)) dots.c p_i^(E(i,n)) dots.c = product_(i=1)^oo p_i^(E(i,n)) = product_(i=1)^oo p_i^(sum_(k=1)^oo floor(n / p_i^k)), $ <eq-fact>
  where all but finitely many factors equal $1$ (those with $p_i > n$).
] <cor-fact>

#proof[
  By the fundamental theorem of arithmetic, $n! = product_i p_i^(v_(p_i) (n!))$, and $v_(p_i) (n!) = E(i, n)$ is given by @thm-leg.
]

#corollary[
  $ log n! = sum_(i=1)^oo E(i, n) log p_i = sum_(i=1)^oo sum_(k=1)^oo log p_i floor(n / p_i^k). $ <eq-log>
  Again only finitely many terms are non-zero: those with $p_i^k <= n$.
] <cor-log>

#proof[
  Take logarithms in @eq-fact. The logarithm of a finite product is the sum of the logarithms, and $log p_i$ does not depend on $k$, so it can be moved inside the inner sum.
]

#remark[
  Let $Lambda$ be the von Mangoldt function ($Lambda (m) = log p$ if $m = p^k$ is a prime power with $k >= 1$, and $0$ otherwise) and $psi (x) = sum_(m <= x) Lambda (m)$ the Chebyshev function. Grouping the terms of @eq-log by $m = p_i^k$ gives $log n! = sum_(m <= n) Lambda (m) floor(n / m)$, and since $floor(n / m)$ counts the $j >= 1$ with $j m <= n$, exchanging the order of summation yields $log n! = sum_(j=1)^n psi (n / j)$. This is the classical starting point for Chebyshev-type estimates; see @apostol.
]

// =====================================================================
= Numerical illustration <sec-num>

For a positive integer $v$ let $L = [p_1, dots, p_v]$ be the list of the first $v$ primes and define, for real $x >= 0$,
$ F_v (x) = product_(i=1)^v p_i^(sum_(k=1)^v floor(x / p_i^k)), quad G_v (x) = sum_(i=1)^v sum_(k=1)^v log p_i floor(x / p_i^k) = log F_v (x). $
These are the truncations of @eq-fact and @eq-log to the first $v$ primes and exponents $k <= v$. We used $v = 12$, $L = [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37]$, in Desmos (@fig-prod and @fig-log).

Two facts are worth recording. First, $floor(x / m) = floor(floor(x) / m)$ for every positive integer $m$, so $F_v (x) = F_v (floor(x))$: the functions are step functions, constant between consecutive integers. Second, for an integer $n$ with $n < p_(v+1)$ and $n < 2^(v+1)$ every prime $p_i <= n$ is in $L$ and no exponent $k > v$ can occur ($p_i^k > n$), so $F_v (n) = n!$ and $G_v (n) = log n!$ by @cor-fact and @cor-log. For $v = 12$ this holds exactly for the integers $0 <= n <= 40$, since $p_13 = 41$ and $2^13 = 8192$; at $n = 41$ the factor $41$ is missing from $F_12$. Letting $v$ grow, the truncation error disappears for any fixed $x$.

Desmos evaluates $x!$ at non-integer $x$ through the gamma function, so the plots compare a step function with a continuous curve and agree at the integer points; the step segments start on the curve. @fig-prod and @fig-log are illustrations of the corollaries, not additional evidence for them.

#figure(
  image("figs/desmos1.png", width: 92%),
  caption: [Desmos plot of $F_(12)(x)$ (red step segments) against $x!$ (black curve). The screenshot shows the Desmos definition of $F_(12)$, the slider $v = 12$ and the list $L$.],
) <fig-prod>

#figure(
  image("figs/desmos2.png", width: 62%),
  caption: [Desmos plot of $G_(12)(x)$ (purple step segments) against $log (x!)$ (green curve).],
) <fig-log>

// =====================================================================
= Remarks and open questions <sec-open>

// NEW: one sentence is enough to connect this section to the original.
The underlying argument was first developed by the author in 2018, without knowledge of Legendre's formula. The present note, written in 2026, gives that earlier line of thought a formal mathematical treatment to preserve the original motivation for the investigation. The connection with Legendre's classical result became clear only during the preparation of this exposition.

*Non-integral and complex $n$.* We have considered only integer $n$ (and real $x >= 0$ through $floor(x)$, which just reduces to $floor(x)!$). We have not considered non-integral or complex arguments in any meaningful sense, and it is natural to ask what the primes mean in relation to complex numbers.

*Inverting the identity.* @eq-log expresses the explicitly known quantity $log n!$ in terms of the primes, but it does not by itself give an exact or approximate expression for $p_i$, and we do not know how to obtain one from it. Since the left-hand side is explicit (for example through Stirling's formula), the identity may be read as an equation constraining the sequence $(p_i)$, which is how it enters Chebyshev's estimates; see @apostol.

*Sums to integrals.* A heuristic idea is to replace the sum over $i$ by an integral and to differentiate both sides with respect to $n$. We have not carried this out. Because $floor(dot)$ is a step function, any such argument would need a smoothing or a distributional interpretation.

#counter(heading).update(0)
#set heading(numbering: "A.1")

= Supplementary material <sec-supp>

The author has published other interactive Desmos graphs, which are unrelated to the topic of this note:

+ Heisenberg's uncertainty due to error in wavelengths: #link("https://www.desmos.com/calculator/x8qxa7h3xk")
+ The Mandelbrot curves in the real plane: #link("https://www.desmos.com/calculator/ymy2ysbbw0")
+ Electric fields in 2D: #link("https://www.desmos.com/calculator/qqn9lwngww")
+ Van der Waals compressibility factor: #link("https://www.desmos.com/calculator/wnpawvkiib")
+ Refresh animation domains: #link("https://www.desmos.com/calculator/hqblbt2xmw")

#bibliography("refs.yml", title: "References", style: "springer-mathphys")