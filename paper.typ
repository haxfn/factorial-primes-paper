#set document(title: "Another Function: Deriving Π(n) from |n", author: "Vishal Paudel")
#set page(numbering: "1")
#set text(size: 11pt)
#set par(justify: true)

#let tip(body) = [#text(fill: red)[Reading Rainbow Tip:] #text(fill: gray.darken(30%))[#body]]

// ---------------------------------------------------------------- Cover
#page(numbering: none)[
  #v(25%)
  #text(size: 24pt, fill: rgb("#009bf0"))[Another Function]

  #text(size: 20pt, weight: "bold", fill: rgb("#ff00ff"))[Vishal]

  #text(size: 28pt, weight: "bold")[Deriving Π(n) from #underline[|n]]

  #v(1fr)
  VishalPaudel876\@gmail.com
]

// ---------------------------------------------------------------- Index
= Index

+ Introduction
+ Prime factorisation of (n)!
+ Graphs and illustrations
+ Links to other Desmos Graphs

#tip[This is the 2nd of the elementary papers.]

== Terminology:

- $pi(n)$ = nth prime
- $product_(i=1)^K f(i)$ = product of $f(i)$ from $i=1$ to $i=K$
- $N!$ or $|underline(N)$ $= N(N-1)(N-2)...(2)(1)$ or N factorial

#pagebreak()

// ---------------------------------------------------------------- Introduction
= Introduction

#figure(
  image("figs/books.png", width: 90%),
  caption: [I have interests in various wells and subjects. -Vishal Paudel],
)

Prime numbers are not an easy nut. In this, a reductionist view on the primes hasn't yet yielded a short hand analytical formula for the Nth Prime. It is in essence, to find a philosophical basis to the natural laws. This paper aims at showing a evident connection between factorials of numbers and the prime sequence.

Following I quote Leonhard Euler, peace be upon him

#quote(block: true)[
  "Mathematicians have tried in vain to this day to discover some order in the sequence of prime numbers, and we have reason to believe that it is a mystery into which the human mind will never penetrate."
]

#pagebreak()

// ---------------------------------------------------------------- Prime factorisation
= Prime factorisation of (n)!

#tip[Universality is what intelligence of whatever nature seeks. Primes hold it.]

*To reach a prime factorisation of n! I look at the exponent of ith prime number in n!: I take the example of (100)! First, then extend it.*

== Handwritten notes (transcribed)

In $100! = 100 dot 99 dot 98 dots.c 3 dot 2 dot 1$ I draw the following categories: for $pi(1) = 1^"st" "prime" = 2$, what is the exponent of 2 in $(100)!$?

#table(
  columns: (auto, 1fr, auto),
  align: (center, left, left),
  [*Multiples containing*], [], [*Number of multiples*],
  [$2^1$],
  [$2, 4, 6, 8, 10, 12, 14, 16, 18, dots, 90, 92, 94, 96, 98, 100$],
  [$100/2^1 = 50 = floor(100/2^1)$],

  [$2^2$],
  [$4, 8, 12, 16, dots, 92, 96, 100$],
  [$100/2^2 = 25 = floor(100/2^2)$],

  [$2^3$],
  [$8, 16, dots, 96$],
  [$104/8 - 1 = 12 = floor(100/2^3)$],

  [$dots.v$], [], [],
  [$2^k$], [], [$floor(100/2^k)$],
  [$dots.v$], [], [],
  [$2^oo$], [], [$= 0$],
)

We easily observe 50, 25, 12, 6, 3, 1 ... where $floor(x)$ is rounding down of $x$. $floor(12.5) = 12$.

To reach all the categories hence created, I remove 2 or factor out 2 from each category one by one. This ensures the total number of 2 are counted as each preceding category is removed of all of its 2(s). Thus,

$ "Exponent of" pi(1) = 2 "in" 100! = 50 + 25 + 12 + dots + floor(100/2^k) + dots + floor(100/2^oo) $

where the terms are counted: 50 from $2^1$ multiples (once), 25 from $2^2$ multiples (for the second time), 12 from $2^3$ multiples (for the third time).

This argument can be extended to the $pi(i)$ in $(N)!$: $N! = N dot (N-1)(N-2) dots.c (2)(1)$

#table(
  columns: (auto, 1fr),
  align: (left, left),
  [$(pi(i))^1$], [number of such multiples, taking out $pi(i)$ once],
  [$(pi(i))^2$], [taking out $pi(i)$ for the second time],
  [$(pi(i))^3$], [$dots.v$],
  [$(pi(i))^k$], [taking out $pi(i)$ for the $k^"th"$ time],
  [$(pi(i))^oo eq.dot 0$], [multiples in $(N)!$ (factoring out of all possible)],
)

The sum of all the times factored out equals the exponent of $pi(i)$ in $(N)!$:

$ floor(N/(pi(i))^1) + floor(N/(pi(i))^2) + dots + floor(N/(pi(i))^k) $

where $floor(x) = "floor"(x)$. Hence,

$ "Exponent of" pi(i) "in" N! = sum_(k=1)^oo floor(N/(pi(i))^k) $

\* this argument: $floor(12.5) = 12$ \
\* this argument holds only if $pi(i)$ is prime.

#figure(
  image("figs/handwritten.png", width: 75%),
  caption: [Original handwritten page],
)

#pagebreak()

== Derivation

So since exponent of $pi(i)$ in $n!$ is:

$ E(i, n) = sum_(k=1)^oo floor(n/(pi(i))^k) $

The factorisation of $n!$ :

$ n! = 2^(E(1,n)) * 3^(E(2,n)) * 5^(E(3,n)) dots pi(i)^(E(i,n)) dots pi(oo)^(E(oo,n)) $

In other words :

$ n! = product_(i=1)^oo pi(i)^(E(i,n)) = product_(i=1)^oo pi(i)^(sum_(k=1)^oo floor(n/(pi(i))^k)) $

$ ==> log(n!) = E(i,n) * log(product_(i=1)^oo pi(i)) $

or

$ log(n!) = (sum_(i=1)^oo log(pi(i))) (sum_(k=1)^oo floor(n/(pi(i))^k)) $

Since $log(a * b dots c) = log(a) + log(b) + dots log(c)$

$ log(n!) = sum_(i=1)^oo { log(pi(i)) * sum_(k=1)^oo floor(n/(pi(i))^k) } $

since $a * sum_(i=1)^oo f(i) = sum_(i=1)^oo a * f(i)$ if $a$ is constant with respect to $i$

simmilarly,

$ log(n!) = sum_(i=1)^oo { sum_(k=1)^oo log(pi(i)) * floor(n/(pi(i))^k) } $

Hence, assuming no mistakes in above arguments,

$ log(n!) = sum_(i=1)^oo sum_(k=1)^oo log(pi(i)) * floor(n/(pi(i))^k) $

I don't know now how to reach an exact or aproximate expression for $pi(i)$.

—Vishal Paudel

Although, I think the sum to be turned to an integral and taken a derivative on both sides

#pagebreak()

// ---------------------------------------------------------------- Graphs
= Graphs and illustrations

I have not considered non-integral n, nor have I considered n being any complex number. Though it leaves me only aw-stuck given my growing knowledge and imagination. But, I wonder what primes mean in relation to complex numbers. The following are two graphs showing if the derivation fits the data.

#figure(
  image("figs/desmos1.png", width: 90%),
  caption: [Desmos graph 1: the product form against $x!$ (limit $v -> oo$).],
)

Desmos entries in this graph:

- $f(x) = product_(n=1)^v (L[n])^(sum_(k=1)^v "floor"(x / (L[n])^k))$
- $p(x) = x!$
- $v = 12$ (slider from $-10$ to $50$)
- $L = [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37]$ (12 element list)
- Note: "Limit v tends to infinity"

#figure(
  image("figs/desmos2.png", width: 90%),
  caption: [Desmos graph 2: the log form against $ln(x!)$. "This confirms the derivation"],
)

Desmos entries in this graph:

- $f_2(x) = sum_(n=1)^v sum_(k=1)^v ln(L[n]) "floor"(x / (L[n])^k)$
- $ln(x!)$
- $v = 12$ (slider from $-10$ to $50$)
- $L = [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37]$ (12 element list)

#pagebreak()

// ---------------------------------------------------------------- Links
= Links to other Desmos Graphs

It has been devine for me to use desmos ever since I discovered it. It only makes me beg the question: how many more platforms don't I know about. Why haven't the best resources been transparent?

!1) Heisenberg's uncertainty due to error in wavelengths: \
#link("https://www.desmos.com/calculator/x8qxa7h3xk")

!2) The Mandelbrot Curves in real plane: \
#link("https://www.desmos.com/calculator/ymy2ysbbw0")

!3) Electric fields in 2d: \
#link("https://www.desmos.com/calculator/qqn9lwngww")

!4) Van-Der-Wals Compressibility factor: \
#link("https://www.desmos.com/calculator/wnpawvkiib")

!5) Refresh animation domains: \
#link("https://www.desmos.com/calculator/hqblbt2xmw")
