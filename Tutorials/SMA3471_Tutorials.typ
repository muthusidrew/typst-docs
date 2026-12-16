#import "@local/assignment-template:0.1.0": *
#import "@local/calc-helpers:0.3.0": *
#import "@preview/nth:1.0.1": *
#import "@preview/cetz:0.5.1": canvas, draw
#import "@preview/cetz-plot:0.1.4": plot

#show: assignment.with(assignment-name: "SMA3471 Tutorial")

= Exercise 1

#numed-question(
  lead: [A die is loaded such that the probability of a face showing up is proportional to the face number. Determine the probability of each sample point.],
)[
  #answer-box()[
    Since the probability of a face showing up is proportional to the face number:
    $
      P(X = x) = k times x
    $
    From Kolmogorov's axioms we know that the sum probability of all possibilities is 1. Hence:
    $
      P(1) + P(2) + P(3) + P(4) + P(5) + P(6) & = 1 \
                     k(1 + 2 + 3 + 4 + 5 + 6) & = 1
    $
    Which gives:
    $
      21k & = 1 \
        k & = 1/21
    $
    #align(center)[
      #table(
        columns: (auto, auto, auto, auto, auto, auto, auto),
        $x$, "1", "2", "3", "4", "5", "6",
        $P(X = x)$, $1/21$, $2/21$, $3/21$, $4/21$, $5/21$, $6/21$,
      )
    ]
  ]
]

#numed-question(
  lead: [
    Roll a fair die and let $X$ be the square of the score that shows up.
    Write down the probability distribution of $X$ hence compute:
  ],
)[
  #answer-box()[
    #align(center)[
      #table(
        columns: (auto, auto, auto, auto, auto, auto, auto),
        $x$, "1", "4", "9", "16", "25", "36",
        $P(X = x)$, $1/6$, $1/6$, $1/6$, $1/6$, $1/6$, $1/6$,
      )
    ]
  ]

  #sub-question(
    [$P(X < 15)$],
    answer: answer-box()[
      From the above table we see
      $
        P(X < 15) & = P(1) + P(4) + P(9) \
                  & = 1/6 times 3 \
                  & = 1/2
      $
    ],
  )

  #sub-question(
    [$P(3 < X < 30)$],
    answer: answer-box()[
      $
        P(3 < X < 30) & = P(4) + P(9) + P(16) + P(25) \
                      & = 1/6 times 4 \
                      & = 2/3
      $
    ],
  )
]

// Question 3
#numed-question(
  lead: [
    Let X be the random variable the number of fours observed when two dice are rolled together once.
    Show that X is a discrete random variable.
  ],
)[
  #answer-box()[
    #{
      let counts = (0, 0, 0)

      // Pre-calculate the grid cells and track counts
      let cells = ()

      // Header row cells
      cells.push([]) // empty top-left corner
      for y in range(1, 7) {
        cells.push([*#y*])
      }

      // Grid rows
      for x in range(1, 7) {
        cells.push([*#x*]) // row header
        for y in range(1, 7) {
          let n = if x == 4 and y == 4 { 2 } else if x == 4 or y == 4 { 1 } else { 0 }
          counts.at(n) += 1
          cells.push([($#x, #y$)])
        }
      }

      [The probability space of two dice rolled together is:]
      align(center)[
        #table(
          columns: 7,
          align: center + horizon,
          ..cells
        )
      ]
      [The above gives us a probability distribution:]
      align(center)[
        #table(
          columns: 4,
          "x", "0", "1", "2",
          [$P(X = x)$], [#simp-frac(counts.at(0), 36)], [#simp-frac(counts.at(1), 36)], [#simp-frac(counts.at(2), 36)],
        )
      ]
      [This in turn shows that $op("Range")(X) = {0, 1, 2}$.]
      [Since the range is finite containing 3 distinct numbers $X$ satisfies the mathematical definition of a discrete random variable.]
    }
  ]
]

// Question 4
#numed-question(
  lead: [The PMF of a discrete random variable X is given by $P(X = x) = k x$ for $x = 1, 2, 3, 4, 5, 6$. Find:],
)[
  #sub-question(
    [The value of the constant k],
    answer: answer-box()[
      The value of $k$ is #simp-frac(1, range(1, 7).sum()).

      #table(
        columns: 7,
        "x", ..range(1, 7).map(x => [#x]),
        [$P(X = x)$], ..range(1, 7).map(x => simp-frac(x, range(1, 7).sum())),
      )
    ],
  )

  #sub-question(
    [$P(X < 4)$],
    answer: answer-box()[
      $
        frac(1 + 2 + 3, 21) \
        #simp-frac(range(1, 4).sum(), range(1, 7).sum())
      $
    ],
  )

  #sub-question(
    [$P(3 lt.eq X < 6)$],
    answer: answer-box()[
      $
        frac(3 + 4 + 5, 21) \
        #simp-frac(range(3, 6).sum(), range(1, 7).sum())
      $
    ],
  )
]

// Question 5
#numed-question(
  lead: [
    A fair coin is flipped until a head appears.
    Let N represent the number of tosses required to realize a head.
    Find:
  ],
)[
  #sub-question(
    [The PMF of N],
    answer: answer-box()[
      To get the first head on the n#super[th] toss it means all the other tosses were tails.
      Take $p$ to be the probability of getting head /*damn near impossible(double entendre on head)*/.
      The probability of getting head on the n#super[th] toss is therefore:
      $
        P(N = n) = (1 - p)^(n - 1) dot p
      $
      Substituting the given value:
      $
        P(N = n) = (frac(1, 2))^(n)
      $
    ],
  )

  #sub-question(
    [$P(N < 2)$],
    answer: answer-box()[
      It took less than 2 tosses to get head/*I refuse to grow up this double entendre is genuinely making me lol */ meaning it was one toss
      $
        P(1) = 1/2
      $
    ],
  )

  #sub-question(
    [$P(N gt.eq 2)$],
    answer: answer-box()[
      Using the complements rule:
      $
        P(not 1) & = 1 - 0.5 \
                 & = 0.5
      $
      /* We are therefore guaranteed head yaaay */
    ],
  )
]

// Question 6
#numed-question(
  lead: [
    A discrete random variable Y has a PMF given by $P(Y = y) = c(3/4)^y$ for $y = 0, 1, 2, ...$.
    Find , $P(X < 3)$ and $P(X >= 3)$.
  ],
)[
  #sub-question(
    [The value of the constant c],
    answer: answer-box()[
      From Kolmogorov's axioms:
      $
             sum_(y=0)^(oo) P(Y=y) & = 1 \
         sum_(y=0)^(oo) c(3/4)^(y) & = 1 \
        c sum_(y=0)^(oo) (3/4)^(y) & = 1 \
      $

      The above summation is an infinite geometric series of the form:
      $
        sum_(y=0)^(oo) r^(y)
      $
      where $r = 3/4$.

      Since $|r| < 1$ the series converges to $frac(1, 1 - r)$:
      $
        sum_(y=0)^(oo) (3/4)^(y) & = frac(1, 1 - 3/4) \
                                 & = 1 / 0.25 \
                                 & = 4
      $

      Hence $4c = 1$ meaning $c = 1/4$.
    ],
  )

  #sub-question(
    [$P(Y < 3)$],
    answer: answer-box()[
      $
        1/4[1 + 3/4 + 9/16] \
        #dec-to-frac((1 / 4) * (1 + 3 / 4 + 9 / 16))
      $
    ],
  )

  #sub-question(
    [$P(Y gt.eq 3)$],
    answer: answer-box()[
      We use complements rule:
      $
        1 - P(X < 3) \
        1 - #dec-to-frac((1 / 4) * (1 + 3 / 4 + 9 / 16))\
        #dec-to-frac(1 - ((1 / 4) * (1 + 3 / 4 + 9 / 16)))
      $
    ],
  )
]

// Question 7
#numed-question(
  lead: [Verify that $f(x) = (2x) / (k(k+1))$ for $y = 0, 1, 2, ..., k$ can serve as a PMF of a random variable X.],
)[
  #answer-box()[
    We have to prove non-negativity for any valid value of $x$ and that the summation of $f(x)$ is 1.
    The term $k(k+1)$ is non-negative for any non-negative integer $k$ and $x in bb(N)_(0)$ $f(x)$ is non-negative.

    For the summation condition:
    $
      sum_(x=1)^(k) frac(2x, k(k + 1)) \
      frac(2, k(k + 1)) sum_(x=1)^(k) x\
    $

    The expression for the sum of the first $k$ natural numbers is:
    $
      frac(k(k + 1), 2)
    $

    Hence:
    $
      frac(2, k(k + 1)) dot frac(k(k + 1), 2) \
      1
    $

    Fulfilling the summation condition and proving $f(x)$ is indeed a PMF.
  ]
]

// Question 8 tst
#numed-question(
  lead: [For each of the following determine c so that the function can serve as a PMF of a random variable X.],
)[
  #sub-question(
    [$f(x) = c$ for $x = 1, 2, 3, 4, 5$],
    answer: answer-box()[
      $
        c sum_(x=1)^(5) 1 & = 1 \
                       5c & = 1 \
                        c & = 1/5
      $
      #align(center)[
        #table(
          columns: 6,
          "x", ..range(1, 6).map(x => [#x]),
          [$P(X = x)$], ..range(1, 6).map(x => [$frac(1, 5)$]),
        )
      ]
      $
        P(X = x) = 1/5
      $
    ],
  )
  #sub-question(
    [$f(x) = c x$ for $x = 1, 2, 3, 4, 5$],
    answer: answer-box()[
      $
        c sum_(x=1)^(5) x & = 1 \
                      15c & = 1 \
                        c & = 1/15
      $
      #align(center)[
        #table(
          columns: 6,
          "x", ..range(1, 6).map(x => [#x]),
          [$P(X = x)$], ..range(1, 6).map(x => [#simp-frac(x, range(1, 6).sum())]),
        )
      ]
      $
        P(X = x) = x/15
      $
    ],
  )
  #sub-question(
    [$f(x) = c x^2$ for $x = 0, 1, 2, ..., k$],
    answer: answer-box()[
      $
                      c sum_(x=0)^(k) x^2 & = 1 \
        c dot (frac(k(k + 1)(2k + 1), 6)) & = 1 \
                                        c & = frac(6, k(k + 1)(2k + 1))
      $
      $
        P(X = x) = (frac(6, k(k + 1)(2k + 1))) x^2
      $
    ],
  )
  #sub-question(
    [$f(x) = c/2^x$ for $x = -1, 0, 1, 2$],
    answer: answer-box()[
      $
                                        c sum_(x=-1)^(2) frac(1, 2^(x)) & = 1 \
        #dec-to-frac(range(-1, 3).map(x => 1 / calc.pow(2, x)).sum()) c & = 1 \
                                                                      c & = 4/15
      $
      #align(center)[
        #table(
          columns: 5,
          "x", ..range(-1, 3).map(x => [#x]),
          [$P(X = x)$], ..range(-1, 3).map(x => [#dec-to-frac(4 / 15 * (1 / calc.pow(2, x)))]),
        )
      ]
      $
        P(X = x) = frac(4, 15) dot frac(1, 2^(x))
      $
    ],
  )
  #sub-question(
    [$f(x) = (x-2)/c$ for $x = 1, 2, 3, 4, 5$],
    answer: answer-box()[
      $
                               1/c sum_(x=1)^(5) x-2 & = 1 \
        1/c dot #(range(1, 6).map(x => x - 2)).sum() & = 1 \
                                                   c & = 5
      $
      #align(center)[
        #table(
          columns: 6,
          "x", ..range(1, 6).map(x => [#x]),
          [$P(X = x)$], ..range(1, 6).map(x => [#((x - 2) / 5)]),
        )
      ]
      $
        P(X = x) = (x - 2)/5
      $
      The above is an invalid PMF since the $P(1) = -0.2$ and $P(2) = 0$
    ],
  )
  #sub-question(
    [$f(x) = (x^2 - x + 1)/c$ for $x = 1, 2, 3, 4, 5$],
    answer: answer-box()[
      $
                               1/c sum_(x=1)^(5) x^2 - x + 1 & = 1 \
        1/c dot #(range(1, 6).map(x => x * x - x + 1)).sum() & = 1 \
                                                           c & = 45
      $
      #align(center)[
        #table(
          columns: 6,
          "x", ..range(1, 6).map(x => [#x]),
          [$P(X = x)$], ..range(1, 6).map(x => [#calc.round((x * x - x + 1) / 45, digits: 2)]),
        )
      ]
      $
        P(X = x) = frac(x^2 - x + 1, 45)
      $
    ],
  )
  #sub-question(
    [$f(x) = c(x^2 + 1)$ for $x = 0, 1, 2, 3$],
    answer: answer-box()[
      $
                               c sum_(x=1)^(5) x^2 + 1 & = 1 \
        c dot #(range(0, 4).map(x => x * x + 1)).sum() & = 1 \
                                                     c & = 18
      $
      #align(center)[
        #table(
          columns: 5,
          "x", ..range(0, 4).map(x => [#x]),
          [$P(X = x)$], ..range(0, 4).map(x => [#calc.round((x * x + 1) / 18, digits: 2)]),
        )
      ]
      $
        P(X = x) = frac(x^2 + 1, 18)
      $
    ],
  )
  #sub-question(
    [$f(x) = c x binom(5, x)$ for $x = 1, 2, 3$],
    answer: answer-box()[
      $
                              c sum_(x=1)^(3) (cancel(frac(x, x)) dot frac(5!, (x - 1)!(5 - x)!)) & = 1 \
        c dot #(range(1, 4).map(x => calc.fact(5) / (calc.fact(x - 1) * calc.fact(5 - x))).sum()) & = 1 \
                                                                                                c & = 1/55
      $
      #align(center)[
        #table(
          columns: 4,
          "x", ..range(1, 4).map(x => [#x]),
          [$P(X = x)$],
          ..range(1, 4).map(x => [#calc.round(calc.fact(5) / (calc.fact(x - 1) * calc.fact(5 - x)) / 55, digits: 2)]),
        )
      ]
      $
        P(X = x) = frac(x, 55) binom(5, x)
      $
    ],
  )
  #sub-question(
    [$f(x) = c(1/6)^x$ for $x = 0, 1, 2, 3, ...$],
    answer: answer-box()[
      $
        c sum_(x=0)^(oo) (1/6)^(x) & = 1 \
            c dot frac(1, 1 - 1/6) & = 1 \
                         c dot 6/5 & = 1 \
                                 c & = 5/6
      $
      $
        P(X = x) = 5 dot (1/6)^(x + 1)
      $

    ],
  )
  #sub-question(
    [$f(x) = c 2^(-x)$ for $x = 0, 1, 2, ...$],
    answer: answer-box()[
      $
        c sum_(x=0)^(oo) (1/2)^(x) & = 1 \
            c dot frac(1, 1 - 1/2) & = 1 \
                           c dot 2 & = 1 \
                                 c & = 1/2
      $
      $
        P(X = x) = (1/2)^(x + 1)
      $
    ],
  )
]

// Question 9
#numed-question(
  lead: [A coin is loaded so that heads is three times as likely as the tails.],
)[
  #sub-question(
    [For 3 independent tosses of the coin find the PMF of the total number of heads realized and the probability of realizing at most 2 heads.],
    answer: answer-box()[
      Take $p$ as the probability we realize head /* manifesting (I may need help)*/.
      $p/3 + p = 1$ hence $p = 3/4$.
      For 3 independent tosses the are four possible counts for head: 0,1,2,3
      #{
        let n = 3
        let x-vals = range(0, n + 1)

        let pmf-vals = x-vals.map(x => {
          let possiblities = nCr(n, x)
          let num = possiblities * calc.pow(3, x)
          let den = calc.pow(4, n)
          [$frac(#str(num), #str(den))$]
        })
        align(center)[
          #table(
            columns: (auto, ..x-vals.map(_ => auto)),
            [$x$], ..x-vals.map(x => [#x]),
            [$P(X = x)$], ..pmf-vals,
          )
        ]
      }
      With the PMF given as:
      $
        P(X = x) = binom(3, x) dot (3/4)^(x) dot (1/4)^(3 - x)
      $

      Reading the table the probability we get head at most twice:
      $
        frac(1 + 9 + 27, 64) \
        37/64
      $
    ],
  )
  #sub-question(
    [
      A game is played such that you earn 2 points for a head and lose 5 points for a tail.
      Write down the probability distribution of the total scores after 4 independent tosses of the coin.
    ],
    answer: answer-box()[
      Since:
      $
        s = 2x - 5(n - x) = 7x - 5n
      $
      is one-to-one, each score corresponds to exactly one value of $x$.
      Hence the probability of a given score is:
      $
        P(S = s) = P(X = x) = binom(n, x) dot (3/4)^(x) dot (1/4)^(n - x)
      $
      where $n$ is the number of tosses and $x$ is the number of times heads lands in those tosses.

      #{
        let n = 4
        let x-vals = range(0, n + 1)
        let scores = x-vals.map(x => [#(7 * x - 5 * n)])
        let probabilities = x-vals.map(x => {
          let possiblities = nCr(n, x)
          let num = possiblities * calc.pow(3, x)
          let den = calc.pow(4, n)
          [$frac(#str(num), #str(den))$]
        })
        align(center)[
          #table(
            columns: (auto, ..x-vals.map(_ => auto)),
            [$s$], ..scores,
            [$P(S = s)$], ..probabilities,
          )
        ]
      }
    ],
  )
]

// Question 10
#numed-question(
  lead: [
    For an on-line electronics retailer, X = "the number of Zony digital cameras returned per day" follows the distribution given by
    #align(center)[
      #table(
        columns: (auto, auto, auto, auto, auto, auto, auto),
        $x$, "0", "1", "2", "3", "4", "5",
        $P(X=x)$, "0.05", "0.1", $t$, "0.2", "0.25", "0.1",
      )
    ]
    Find:
  ],
)[
  #sub-question(
    [The value of $t$],
    answer: answer-box()[
      $
        #calc.round(0.05 + 0.1 + 0.2 + 0.25 + 0.1, digits: 2) + t & = 1 \
                                                                t & = 0.3
      $

    ],
  )

  #sub-question(
    [$P(X > 3)$],
    answer: answer-box()[
      $
        0.25 + 0.1 \
        0.35
      $
    ],
  )
]

// Question 11
#numed-question(
  lead: [Out of 5 components, 3 are domestic and 2 are imported. 3 components are selected at random (without replacement). Obtain the PMF of X = "number of domestic components picked" (make a table).],
)[
  #answer-box()[
    The probability of picking a domestic component is $3/5$.
    Since there is no replacement this is a hypergeometric.
    The probability $k$ successes in $n$ draws is thus:
    $
      P(X = k) = frac(binom(K, k) binom(N - K, n - k), binom(N, n))
    $
    where:
    $
      N & ": The total population size" \
      K & ": Number of success items in the population" \
      n & ": Samples size drawn" \
      k & ": number of observed successes in the sample"
    $

    There are 3 possibilities for the number of domestic components picked: 1, 2, 3.
    Zero is not a possibility since there are only 2 imported components out of the 5.
    #{
      let n = 3
      let x-vals = range(1, n + 1)

      align(center)[
        #table(
          columns: (auto, ..x-vals.map(_ => auto)),
          [$x$], ..x-vals.map(x => [#x]),
          [$P(X = x)$],
          ..x-vals.map(x => {
            let prob = dec-to-frac(hypergeometric(5, 3, 3, x))
            [#prob]
          }),
        )
      ]
    }
    The PMF is:
    $
      P(X = x) & = frac(binom(3, x) binom(2, 3 - x), binom(5, 3)) \
               & = frac(binom(3, x) binom(2, 3 - x), 10)
    $
  ]
]

#pagebreak()

= Exercise 2

#numed-question(
  lead: [
    Suppose that the random variable $X$ has probability density function given by
    $
      f(x) = cases(
        c x "," & 0 <= x <= 1,
        0 "," & "elsewhere"
      )
    $
    Find:
  ],
)[
  #sub-question(
    [The value of the constant $c$],
    answer: answer-box()[
      $
        integral_0^(1) c x dif x & = 1 \
                  c[x^2/2]_0^(1) & = 1 \
                       1/2 dot c & = 1 \
                               c & = 2
      $
    ],
  )

  #sub-question(
    [Determine $m$ so that $P(X <= m) = 1/2$.],
    answer: answer-box()[
      $
        integral_0^(m) 2x dif x & = 1/2 \
                        m^2 - 0 & = 1/2 \
                              m & = 1/sqrt(2)
      $
    ],
  )
]

#numed-question(
  lead: [
    Let X be a continuous random variable with PDF
    $
      f(x) = cases(
        x/5 + k"," & 0 <= x <= 3,
        0"," & "elsewhere"
      )
    $
    Find
  ],
)[
  #sub-question(
    [The value of the constant $k$],
    answer: answer-box()[
      $
        integral_0^(3) x/5 + k dif x & = 1 \
                [x^2/10 + k x]_0^(3) & = 1 \
                         (9/10 + 3k) & = 1 \
                                  3k & = 1/10 \
                                   k & = 1/30
      $
    ],
  )

  #sub-question(
    [Compute $P(1 < X < 3)$.],
    answer: answer-box()[
      $
        P(1 < X < 3) & = integral_1^(3) x/5 + 1/30 dif x \
                     & = 1/30 integral_1^(3) 6x + 1 dif x \
                     & = 1/30 [3x^2 + x]_1^(3) \
                     & = frac(30 - 4, 30) \
                     & = #simp-frac(26, 30)
      $
    ],
  )
]

#numed-question(
  lead: [
    A continuous random variable Y has the PDF given by
    $
      f(y) = cases(
        k(1 + y)"," & 4 <= y <= 7,
        0"," & "elsewhere"
      )
    $
    Find:
  ],
)[
  #sub-question(
    [The value of the constant $k$],
    answer: answer-box()[
      $
        k integral_4^(7) 1 + y dif y & = 1 \
                 k [y + y^2/2]_4^(7) & = 1 \
            k [(49/2 + 7) - (8 + 4)] & = 1 \
                            k [19.5] & = 1 \
                                   k & = 2/39
      $
    ],
  )

  #sub-question(
    [Compute $P(Y < 5)$ and $P(5 < Y < 6)$],
    answer: answer-box()[
      $
        P(Y < 5) & = 2/39 integral_4^(5) 1 + y dif y \
                 & = 2/39[y^2/2 + y]_4^(5) \
                 & = 2/39[12.5 + 5 - 8 - 4] \
                 & = 2/39 dot 11/2 \
                 & = #simp-frac(2 * 11, 39 * 2)
      $
      $
        P(5< Y < 6) & = 2/39 integral_5^(6) 1 + y dif y \
                    & = 2/39[y^2/2 + y]_5^(6) \
                    & = 2/39[18 + 6 - 12.5 - 5] \
                    & = 2/39 dot 13/2 \
                    & = #simp-frac(2 * 13, 39 * 2)
      $
    ],
  )
]

#numed-question(
  lead: [A continuous random variable X has the PDF given by
    $
      f(x) = cases(
        k(1 + x)^2"," & -2 <= x <= 0,
        4k"," & 0 < x <= 3/4,
        0"," & "elsewhere"
      )
    $
    Find:],
)[
  #sub-question(
    [The value of the constant $k$],
    answer: answer-box()[
      $
        k integral_(-2)^(0) (1 + x)^2 dif x + k integral_0^(3/4) 4 dif x & = 1 \
                      k [frac((1 + x)^(3), 3)]_(-2)^(0) + k [4x]_0^(3/4) & = 1 \
                                                          k [2/3] + k[3] & = 1 \
                                                              k dot 11/3 & = 1 \
                                                                       k & = 3/11
      $
    ],
  )

  #sub-question(
    [Compute $P(X > 1)$ and $P(-1 < X < 1)$.],
    answer: answer-box()[
      $
        P(X > 1) = 0
      $
      $
        P( -1 < X < 1) & = 3/11 integral_(-1)^(0) (1 + x)^2 dif x + 3/11 integral_0^(3/4) 4 dif x \
                       & = 3/11 dot [1/3] + 3/11 dot [3] \
                       & = 10/11
      $
    ],
  )
]

#numed-question(
  lead: [
    A continuous random variable X has the PDF given by
    $
      f(x) = cases(
        k x"," & 0 <= x <= 2,
        k(4 - x)"," & 2 < x <= 4,
        0"," & "elsewhere"
      )
    $
    Find:
  ],
)[
  #sub-question(
    [The value of the constant $k$],
    answer: answer-box()[
      $
                                              & = 1 \
        k [x^2/2]_0^(2) + k[4x - x^2/2]_2^(4) & = 1 \
                              k[2] + k[8 - 6] & = 1 \
                                      k dot 4 & = 1 \
                                            k & = 1/4
      $
    ],
  )

  #sub-question(
    [Compute $P(X > 3)$ and $P(1 < X < 3)$],
    answer: answer-box()[
      $
        P(X > 3) & = 1/4 integral_3^(4) 4 - x dif x \
                 & = 1/4 [4x - x^2/2]_3^(4) \
                 & = 1/4 [8 - 7.5] \
                 & = #simp-frac(1 * 1, 4 * 2)
      $
      $
        P(1 < X < 3) & = 1/4 integral_1^(2) x dif x + 1/4 integral_2^(3) 4 - x dif x \
                     & = 1/4 [x^2/2]_1^(2) + 1/4[4x - x^2/2]_2^(3) \
                     & = 1/4 dot [2 - 1/2] + 1/4 dot [7.5 - 6] \
                     & = 3/8 + 3/8 \
                     & = 3/4
      $
    ],
  )
]

#pagebreak()

= Exercise 3

#numed-question(
  lead: [The PDF of a continuous random variable $X$ is given by
    $
      f(x) = cases(
        C/sqrt(x)"," & 0 <= x <= 4,
        "0," & "elsewhere"
      )
    $
    Find:
  ],
)[
  #sub-question(
    [The value of the constant $C$],
    answer: answer-box()[
      $
        1 & = C integral_(0)^(4) frac(1, sqrt(x)) dif x \
          & = 2C lr(sqrt(x)|)_(0)^(4) \
          & = 4 C \
        C & = 1/4
      $
    ],
  )

  #sub-question(
    [The CDF of $X$],
    answer: answer-box()[
      $
        F(x) & = 1/4 integral_(0)^(x) 1/sqrt(t) dif t && quad "for " 0 lt.eq x lt.eq 4 \
             & = 1/2 sqrt(x)
      $

      Thus:
      $
        F(x) = cases(
          0 & ", " x < 0,
          1/2 sqrt(x) & ", " 0 lt.eq x lt 4,
          1 & ", " x gt.eq 4
        )
      $
    ],
  )

  #sub-question(
    [$P(X >= 1)$.],
    answer: answer-box()[
      $
        P(X gt.eq 1) & = 1 - 1/2 sqrt(1) \
                     & = 1/2
      $
    ],
  )
]

#numed-question(
  lead: [The PDF of a random variable $X$ is given by
    $
      g(x) = cases(
        k x (1 - x)"," & 0 <= x <= 1,
        "0," & "elsewhere"
      )
    $
    Find:
  ],
)[
  #sub-question(
    [The value of the constant $k$.],
    answer: answer-box()[
      $
        1 & = k integral_(0)^(1)(x - x^2) dif x \
          & = k [x^2/2 - x^3 /3]_(0)^(1) \
          & = k 1 /6 \
        k & = 6
      $
    ],
  )

  #sub-question(
    [The CDF of $X$.],
    answer: answer-box()[

      $
        G(x) & = 6 integral_(0)^(x) (t - t^2) dif t && quad "for " 0 lt.eq x lt.eq 1 \
             & = 3x^2 - 2x^(3)
      $
      $
        G(x) = cases(
          0 & ", " x < 0,
          3x^2 - 2x^(3) & ", " 0 lt.eq x < 1,
          1 & ", " x > 1
        )
      $
    ],
  )

  #sub-question(
    [The value of $m$ such that $G(m) = 1/2$.],
    answer: answer-box()[
      $
        1/2 & = 3m^2 - 2m^(3)
      $
      #let sols = solve-cubic(4, -6, 0, 1)

      The solutions are #r-show(sols.at(0).at("re")), #r-show(sols.at(1).at("re")) and #r-show(sols.at(2).at("re")).
      The only solution possible for this function without violating Kolmogorov's axioms is #r-show(sols.at(1).at("re")). Thus:
      $
        m = #r-show(sols.at(1).at("re"))
      $
    ],
  )
]

#numed-question(
  lead: [Find the CDF of a random variable Y whose PDF is given by;],
)[
  #sub-question(
    $
      f(x) = cases(
        1/3"," & 0 <= x <= 1,
        1/3"," & 2 <= x <= 4,
        "0," & "elsewhere"
      )
    $,
    answer: answer-box()[
      $
        G(x) & = integral_(0)^(x) 1/3 dif t       && quad "for " 0 lt.eq x lt 1 \
             & = x/3 \
        G(x) & = integral_(0)^(x) 1/3 dif t       && quad "for " 1 lt.eq x lt 2 \
             & = 1/3 + integral_(1)^(x) 0 dif t \
             & = 1/3 \
        G(x) & = integral_(0)^(x) 1/3 dif t       && quad "for " 2 lt.eq x lt.eq 4 \
             & = 1/3 + integral_(2)^(x) 1/3 dif t \
             & = 1/3 + x/3 - 2/3 \
             & = frac(x - 1, 3)
      $
      Thus:
      $
        G(x) = cases(
          0 & ", " x <0,
          x/3 & ", " 0 lt.eq x < 1,
          1/3 & ", " 1 lt.eq x < 2,
          frac(x - 1, 3) & ", " 2 lt.eq x < 4,
          1 & ", " x gt.eq 4
        )
      $
    ],
  )
  #sub-question(
    $
      f(x) = cases(
        x/2"," & 0 <= x <= 1,
        1/2"," & 1 <= x <= 2,
        (3-x)/2"," & 2 <= x <= 3,
        "0," & "elsewhere"
      )
    $,
    answer: answer-box()[
      $
        F(x) & = integral_(0)^(x) t/2 dif t                  && quad "for " 0 lt.eq x lt 1 \
             & = x^2/4 \
        F(x) & = 1/4 + integral_(1)^(x) 1/2 dif t            && quad "for " 1 lt.eq x lt 2 \
             & = 1/4 + x/2 - 1/2 \
             & = frac(2x - 1, 4) \
        F(x) & = 3/4 + integral_(2)^(x) frac(3 - t, 2) dif t && quad "for " 2 lt.eq x lt.eq 3 \
             & = 3/4 + frac(6x - x^2, 4) - 2 \
             & = frac(-x^2 + 6x - 5, 4)
      $
      Thus:
      $
        F(x) = cases(
          0 & ", " x <0,
          x^2/4 & ", " 0 lt.eq x < 1,
          frac(2x - 1, 4) & ", " 1 lt.eq x < 2,
          frac(-x^2 + 6x - 5, 4) & ", " 2 lt.eq x < 3,
          1 & ", " x gt.eq 3
        )
      $
    ],
  )
]

#numed-question(
  lead: [If the CDF of a random variable Y is given by $F(y) = 1 - 9/y^3$ for $Y > 3$ and $F(y) = 0$ for $Y < 3$. Find:],
)[
  #sub-question(
    [$P(Y <= 5)$],
    answer: answer-box()[
      $
        P(Y <= 5) & = 9/5^(3) \
                  & = #simp-frac(125 - 9, 125)
      $
    ],
  )

  #sub-question(
    [$P(Y > 8)$],
    answer: answer-box()[
      $
        P(Y > 8) & = 9/8^(3) \
                 & = #simp-frac(9, 512)
      $
    ],
  )

  #sub-question(
    [The PDF of Y.],
    answer: answer-box()[
      $
        F(y) = cases(
          0 & ", " y < 3,
          1 - 9/y^(3) & ", " gt 3
        )
      $
      $
        f(y) & = 0                              && quad "for " y lt 3 \
        F(3) & = 1 - 9/27 = 2/3 \
        f(y) & = frac(dif, dif t) (1 - 9/t^(3)) && quad "for " y gt 3 \
             & = 27/y^4
      $
      The CDF $F(y)$ has a jump discontinuity at $y = 3$ of size $2/3$, indicating a discrete probability mass of $P(Y = 3) = 2/3$. For $y > 3$, the distribution is continuous.

      To express this rigorously as a single probability density function, we use the Dirac delta function $delta$ to capture the discrete mass:
      $
        f(y) = cases(
          0 & ", " y < 3,
          2/3 delta(y - 3) + 27/y^(4) & ", " y gt.eq 3
        )
      $

      To verify this, integrating this PDF recovers the CDF:
      $
        F(y) & = integral_(-oo)^(y) f(t) dif t \
             & = 2/3 + integral_(3)^(y) 27/t^(4) dif t \
             & = 2/3 + [-9/t^(3)]_(3)^(y) \
             & = 2/3 - 9/y^(3) + 9/27 \
             & = 1 - 9/y^(3)
      $
    ],
  )
]

#pagebreak()

= Exercise 4
#{
  let xs = (2, 3, 4, 5, 6)
  let probs = (0.01, 0.25, 0.4, 0.3, 0.04)

  // Pair x and P(X=x) together
  let pairs = xs.zip(probs)

  // Mean: E[X] = sum(x * P(X=x))
  let mean = pairs.map(((x, p)) => x * p).sum()

  // Variance: Var(X) = sum((x - mean)^2 * P(X=x))
  let variance = pairs.map(((x, p)) => calc.pow(x - mean, 2) * p).sum()

  numed-question(
    lead: [
      Suppose $X$ has a probability mass function given by the table below:
      #align(center)[
        #table(
          columns: 6,
          align: center,
          $x$, ..xs.map(x => [#x]),
          $P(X=x)$, ..probs.map(p => [#p]),
        )
      ]
      Find the mean and variance of $X$.
    ],
  )[
    #answer-box()[
      The mean (expected value) is given by:
      $
        mu = E[X] & = sum x dot P(X=x) \
                  & = (2)(0.01) + (3)(0.25) + (4)(0.4) + (5)(0.3) + (6)(0.04) \
                  & = mean
      $

      The variance is given by:
      $
        sigma^2 = "Var"(X) & = sum (x - mu)^2 dot P(X=x) \
                           & = (2 - mean)^2 (0.01) + (3 - mean)^2 (0.25) + (4 - mean)^2 (0.4) \
                           & "   " + (5 - mean)^2 (0.3) + (6 - mean)^2 (0.04) \
                           & = #fmt-num(variance)
      $
    ]
  ]
}

#{
  let xs = range(11, 16)
  let probs = (0.4, 0.2, 0.2, 0.1, 0.1)
  let pairs = xs.zip(probs)
  let mean = pairs.map(((x, p)) => x * p).sum()
  let variance = pairs.map(((x, p)) => calc.pow(x - mean, 2) * p).sum()
  numed-question(
    lead: [Suppose $X$ has a probability mass function given by the table below
      #align(center)[
        #table(
          columns: (auto, ..xs.map(_ => auto)),
          align: center,
          $x$, ..xs.map(x => [#x]),
          $P(X=x)$, ..probs.map(p => [#p]),
        )
      ]
      Find the mean and variance of $X$],
  )[
    #answer-box()[
      The mean is:
      $
        mu & = sum x dot P(X = x) \
           & = mean
      $

      The variance:
      $
        sigma^2 & = sum (x - mu)^2 dot P(X = x) \
                & = variance
      $
    ]
  ]
}

#{
  let xs = range(1, 4)
  let probs = (0.2, 0.3, 0.5)
  let pairs = xs.zip(probs)
  let mean = pairs.map(((x, p)) => x * p).sum()
  let variance = pairs.map(((x, p)) => calc.pow(x - mean, 2) * p).sum()
  let std-dev = calc.sqrt(variance)
  let mean-y = 5 * mean - 10
  let std-dev-y = 5 * std-dev
  numed-question(
    lead: [Let $X$ be a random variable with $P(X = 1) = 0.2$, $P(X = 2) = 0.3$, and $P(X = 3) = 0.5$. What is the expected value and standard deviation of;],
  )[
    #sub-question(
      [$X$],
      answer: answer-box()[
        The PMF is:
        #align(center)[
          #table(
            columns: (auto, ..xs.map(_ => auto)),
            align: center,
            $x$, ..xs.map(x => [#x]),
            $P(X=x)$, ..probs.map(p => [#p]),
          )
        ]
        The expected value is:
        $
          mu & = sum x dot P(X = x) \
             & = mean
        $

        The standard deviation:
        $
          sigma & = sqrt(sum (x - mu)^2 dot P(X = x)) \
                & = #fmt-num(std-dev)
        $
      ],
    )
    #sub-question(
      [$Y = 5X - 10$],
      answer: answer-box()[
        For a linear transformation $Y = a X + b$ where $a$ and $b$ are constants, the mean shifts and scales by $a mu + b$ while the variance scales only by $a^2 sigma^2$.
        $
             mu_Y & = 5mu_X - 10 \
                  & = 5(mean) - 10 \
                  & = #mean-y \
          sigma_Y & = |5|sigma_X \
                  & = 5(#fmt-num(std-dev)) \
                  & approx #fmt-num(std-dev-y)
        $
      ],
    )
  ]
}

#{
  let d = (1 - 0.4) / 3
  let ws = range(0, 4)
  let probs = (2 * d, 0.3, d, 0.1)
  let pairs = ws.zip(probs)
  let mean = pairs.map(((x, p)) => x * p).sum()
  let variance = pairs.map(((x, p)) => calc.pow(x - mean, 2) * p).sum()
  let mean-y = 10 * mean + 25
  let variance-y = 10 * 10 * variance
  numed-question(
    lead: [A random variable $W$ has the probability distribution shown below,
      #align(center)[
        #table(
          columns: 5,
          align: center,
          $w$, "0", "1", "2", "3",
          $P(W=w)$, $2d$, $0.3$, $d$, $0.1$,
        )
      ]
      Find the values of the constant $d$ hence determine the mean and variance of:
    ],
  )[
    #answer-box()[
      $
        d & = frac(1 - 0.4, 3) \
          & = #fmt-num(d)
      $
    ]
    #sub-question(
      [$W$],
      answer: answer-box()[
        The mean is:
        $
          mu & = sum [w dot P(W = w)] \
             & = mean
        $
        The variance is:
        $
          sigma^2 & = sum [(w - mu)^2 dot P(W = w)] \
                  & = variance
        $
      ],
    )

    #sub-question(
      [$Y = 10W + 25$],
      answer: answer-box()[
        Using linear transformation properties
        $
               mu_Y & = 10mu + 25 \
                    & = 10(mean) + 25 \
                    & = #mean-y \
          sigma_Y^2 & = 10^2 sigma^2 \
                    & approx #fmt-num(variance-y)
        $
      ],
    )
  ]
}

#{
  let pprobs = (7, 5, 4, 3, 1)
  let c = 1 / pprobs.sum()
  let xs = range(1, 6)
  let probs = pprobs.map(x => x * c)
  let pairs = xs.zip(probs)
  let mean = pairs.map(((x, p)) => x * p).sum()
  let variance = pairs.map(((x, p)) => calc.pow(x - mean, 2) * p).sum()
  numed-question(
    lead: [A random variable $X$ has the probability distribution shown below,
      #align(center)[
        #table(
          columns: 6,
          align: center,
          $x$, "1", "2", "3", "4", "5",
          $P(X=x)$, $7c$, $5c$, $4c$, $3c$, $c$,
        )
      ]
      Find the values of the constant $c$ hence determine the mean and variance of $X$.],
  )[
    #answer-box()[
      $
        c & = 1/pprobs.sum() \
      $
      The mean is:
      $
        mu & = sum [x dot P(X = x)] \
           & = #fmt-num(mean)
      $
      The variance is:
      $
        sigma^2 & = sum [(x - mu)^2 dot P(X = x)] \
                & = #fmt-num(variance)
      $

    ]
  ]
}


#{
  let (x, y) = solve-2x2(1, 1, 1 - (1 / 6) - (1 / 3) - (1 / 4), 7, 11, (13 / 3) - (2 / 6) - (3 / 3) - (5 / 4))
  let zs = range(0, 4)
  let probs = ((1 / 6), (1 / 3), (1 / 4), x, y)
  let pairs = zs.zip(probs)
  let variance = pairs.map(((x, p)) => calc.pow(x - 13 / 3, 2) * p).sum()
  numed-question(
    lead: [The random variable Z has the probability distribution shown below,
      #align(center)[
        #table(
          columns: 6,
          align: center,
          $z$, "2", "3", "5", "7", "11",
          $P(Z=z)$, $1/6$, $1/3$, $1/4$, $x$, $y$,
        )
      ]
      If $E(Z) = 4 1/3$, find the values of x and y hence determine the variance of Z],
  )[
    #answer-box()[
      We know the total probability should be 1 thus:
      $
        x + y + 1/6 + 1/3 + 1/4 & = 1 \
                          x + y & = 1/4
      $
      We also know the mean is calculated as:
      $
              mu & = sum[z dot P(Z = z)] \
            13/3 & = 1/3 + 1 + 5/4 + 7x + 11y \
        7x + 11y & = 7/4
      $
      Solving the two equations simultaneously yields:
      $
        x = #dec-to-frac(x) \
        y = #dec-to-frac(y)
      $
      The variance is:
      $
        sigma^2 & = sum [(z - mu)^2 dot P(Z = z)] \
                & = #dec-to-frac(variance) \
                & = #fmt-num(variance)
      $
    ]

  ]
}


#{
  let ms = range(1, 9)
  let probs = ms.map(x => x / 36)
  let pairs = ms.zip(probs)
  let mean = pairs.map(((x, p)) => x * p).sum()
  let variance = pairs.map(((x, p)) => calc.pow(x - mean, 2) * p).sum()
  numed-question(
    lead: [A discrete random variable $M$ has the probability distribution
      $
        f(m) = cases(
          m/36"," & m = 1 \, 2\, 3\, dots\, 8,
          0"," & "elsewhere"
        )
      $
      find the mean and variance of $M$],
  )[
    #answer-box()[
      The PMF table is:
      #align(center)[
        #table(
          columns: (auto, ..ms.map(_ => auto)),
          align: center,
          $M$, ..ms.map(x => [#x]),
          $P(M=m)$, ..ms.map(x => simp-frac(x, 36)),
        )
      ]
      The expectation is:
      $
        E(x) & = sum [m dot P(M = m)] \
             & = #dec-to-frac(mean) \
             & = #fmt-num(mean)
      $
      The variance is:
      $
        op("Var")(x) & = sum [(m - mu)^2 dot P(M = m)] \
                     & = #dec-to-frac(variance) \
                     & = #fmt-num(variance)
      $
    ]
  ]
}

#{
  let ys = range(1, 5)
  let probs = ys.map(x => (5 - x) / 10)
  let pairs = ys.zip(probs)
  let mean = pairs.map(((x, p)) => x * p).sum()
  let variance = pairs.map(((x, p)) => calc.pow(x - mean, 2) * p).sum()
  numed-question(
    lead: [For a discrete random variable Y the probability distribution is
      $
        f(y) = cases(
          (5-y)/10"," & y = 1\, 2\, 3\, 4,
          0"," & "elsewhere"
        )
      $
      Calculate $E(Y)$ and $op("Var")(Y)$],
  )[
    #answer-box()[
      The PMF table is:
      #align(center)[
        #table(
          columns: (auto, ..ys.map(_ => auto)),
          align: center,
          $Y$, ..ys.map(x => [#x]),
          $P(Y=y)$, ..ys.map(x => simp-frac((5 - x), 10)),
        )
      ]
      The mean is:
      $
        mu & = sum [y dot P(Y = y)] \
           & = #fmt-num(mean)
      $
      The variance is:
      $
        sigma^2 & = sum [(y - mu)^2 dot P(Y = y)] \
                & = #fmt-num(variance)
      $
    ]
  ]
}

#{
  let xs = range(1, 5)
  let k = 1 / xs.sum()
  let probs = xs.map(x => x * k)
  let pairs = xs.zip(probs)
  let mean = pairs.map(((x, p)) => x * p).sum()
  let variance = pairs.map(((x, p)) => calc.pow(x - mean, 2) * p).sum()
  numed-question(
    lead: [Suppose X has a PMF given by
      $
        f(x) = cases(
          k x"," & "for " x = 1\, 2\, 3\, 4,
          0"," & "elsewhere"
        )
      $
      find the value of the constant $k$ hence obtain the mean and variance of X],
  )[
    #answer-box()[
      $
        k = #dec-to-frac(k)
      $
      Hence the PMF table is:
      #align(center)[
        #table(
          columns: (auto, ..xs.map(_ => auto)),
          align: center,
          $x$, ..xs.map(x => [#x]),
          $P(X=x)$, ..xs.map(x => dec-to-frac(x * k)),
        )
      ]
      The mean is:
      $
        mu & = sum [x dot P(X = x)] \
           & = #fmt-num(mean)
      $
      The variance is:
      $
        sigma^2 & = sum [(x - mu)^2 dot P(X = x)] \
                & = #fmt-num(variance)
      $
    ]
  ]
}

#{
  let xs = range(0, 4)
  let probs = xs.map(x => hypergeometric(10, 4, 3, x))
  let pairs = xs.zip(probs)
  let mean = pairs.map(((x, p)) => x * p).sum()
  let variance = pairs.map(((x, p)) => calc.pow(x - mean, 2) * p).sum()
  numed-question(
    lead: [
      A team of 3 is to be chosen from 4 girl and 6 boys.
      If $X$ is the number of girls in the team, find the probability distribution of $X$ hence determine the mean and variance of $X$
    ],
  )[
    #answer-box()[
      Since a team selection has no replacement the problem is hypergeometric.
      There are 4 possibilities for the number of girls in the team 0, 1, 2, 3.
      Thus the PMF is:
      $
        P(X = x) & = frac(binom(K, x) binom(N - K, n - x), binom(N, n)) \
                 & = frac(binom(4, x) binom(10 - 4, 3 - x), binom(10, 3))
      $
      This gives us the table:
      #align(center)[
        #table(
          columns: (auto, ..xs.map(_ => auto)),
          align: center,
          $X$, ..xs.map(x => [#x]),
          $P(X=x)$, ..probs.map(x => [#dec-to-frac(x)]),
        )
      ]
      The mean is:
      $
        mu & = sum [x dot P(X = x)] \
           & = #fmt-num(mean)
      $
      The variance is:
      $
        sigma^2 & = sum [(x - mu)^2 dot P(X = x)] \
                & = #fmt-num(variance)
      $
    ]
  ]
}

#{
  let xs = range(1, 4)
  let probs = (1 / 6, 2 / 6, 3 / 6)
  let faces = (1, 2, 2, 3, 3, 3)
  let total-outcomes = faces.len() * faces.len() // 36

  // Possible values of T (from 1+1=2 to 3+3=6)
  let ts = range(2, 7)

  // Count combinations (f1, f2) that sum to t
  let t-probs = ts.map(t => {
    let ways = 0
    for f1 in faces {
      for f2 in faces {
        if f1 + f2 == t {
          ways += 1
        }
      }
    }
    ways / total-outcomes
  })
  let pairs = xs.zip(t-probs)
  let mean = pairs.map(((x, p)) => x * p).sum()
  let variance = pairs.map(((x, p)) => calc.pow(x - mean, 2) * p).sum()
  numed-question(
    lead: [
      A fair six sided die has; '1' on one face, '2' on two of it's faces and '3' on the remaining three faces.
      The die is rolled twice.
      If $T$ is the total score write down the probability distribution of $T$ hence determine;
    ],
  )[
    #sub-question(
      [The probability that $T$ is more than 4],
      answer: answer-box()[
        The PMF table of the die is:
        #align(center)[
          #table(
            columns: (auto, ..xs.map(_ => auto)),
            align: center,
            $x$, ..xs.map(x => [#x]),
            $P(X=x)$, ..probs.map(x => [#dec-to-frac(x)]),
          )
        ]

        The possible values for $t$ are 2, 3, 4, 5, 6:
        For $t = 2$ you need {1,1}:
        $
          1/6 times 1/6 = 1/36
        $

        For $t = 3$ you need {1,2} in one of two orders:
        $
          1/6 times 1/3 times 2 = 1/9
        $

        For $t = 4$ you need {1,3} in one of two orders or {2,2}:
        $
          1/6 times 1/2 times 2 + 1/3 times 1/3 = 5/18
        $

        For $t = 5$ you need {2,3} in one of two orders:
        $
          1/3 times 1/2 times 2 = 1/3
        $

        For $t = 6$ you need {3,3}:
        $
          1/2 times 1/2 = 1/4
        $

        The PMF table for the total score is:
        #align(center)[
          #table(
            columns: (auto, ..ts.map(_ => auto)),
            align: center,
            $t$, ..ts.map(t => [#t]),
            $P(T=t)$, ..t-probs.map(p => [#dec-to-frac(p)]),
          )
        ]
        Thus:
        $
          T > 4 & = #dec-to-frac(t-probs.at(3)) + #dec-to-frac(t-probs.at(4)) \
                & = #dec-to-frac(t-probs.at(3) + t-probs.at(4))
        $
      ],
    )
    #sub-question(
      [The mean and variance of T],
      answer: answer-box()[
        The mean is:
        $
          mu & = sum [x dot P(X = x)] \
             & = #fmt-num(mean)
        $
        The variance is:
        $
          sigma^2 & = sum [(x - mu)^2 dot P(X = x)] \
                  & = #fmt-num(variance)
        $
      ],
    )
  ]
}
#numed-question(
  lead: [The PDF of a continuous real value $R$ is given by
    $
      f(r) = cases(
        k r"," & "for " 0 <= r <= 4,
        0"," & "elsewhere"
      )
    $
    Determine $k$. Hence compute:
  ],
)[
  #answer-box()[
    $
      k integral_(0)^(4) r dif r & = 1 \
           k lr(r^2/2 |)_(0)^(4) & = 1 \
                              8k & = 1 \
                               k & = 1/8
    $
  ]

  #sub-question(
    [$P(1 <= R <= 2)$(took the liberty of replacing the 10 with a 1 to make it make sense)],
    answer: answer-box()[
      $
        P(1 lt.eq r lt.eq 2) & = 1/8 integral_(1)^(2) r dif r \
                             & = 1/8[2 - 1/2] \
                             & = 3/16
      $
    ],
  )

  #sub-question(
    [$E(R)$],
    answer: answer-box()[
      $
        E(R) & = 1/8 integral_(0)^(4) r^2 dif r \
             & = 1/8 times 64/3 \
             & = 8/3 \
             & = #fmt-num(8 / 3)
      $
    ],
  )

  #sub-question(
    [$op("Var")(R)$],
    answer: answer-box()[
      $
        op("Var")(R) & = E(R^2) - E(R)^2 \
              E(R^2) & = 1/8 integral_(0)^(4) r^3 dif r \
                     & = 1/8 times 256/4 \
                     & = 8 \
              E(R)^2 & = 64/9 \
        op("Var")(R) & = 8 - 64/9 \
                     & = #simp-frac(72 - 64, 9)
      $
    ],
  )
]

#numed-question(
  lead: [A continuous real value M has the PDF given by
    $
      f(m) = cases(
        k(1 - m/10)"," & "for " 0 lt.eq m lt.eq 10 quad "made the lower limit 0 instead of" -oo,
        0"," & "elsewhere"
      )
    $
    Determine $k$. Hence compute:
  ],
)[
  #answer-box()[
    $
      k integral_(0)^(10) (1 - m/10) dif m & = 1 \
                   k [m - m^2/20]_(0)^(10) & = 1 \
                                        5k & = 1 \
                                         k & = 1/5
    $
  ]

  #sub-question(
    [$E(M)$],
    answer: answer-box()[
      $
        E(R) & = 1/5 integral_(0)^(10) (m - m^2/10) dif m \
             & = 1/5 [m^2/2 - m^(3)/30]_(0)^(10) \
             & = #simp-frac(50, 3 * 5) \
             & = #fmt-num(50 / 15)
      $
    ],
  )

  #sub-question(
    [$op("Var")(M)$],
    answer: answer-box()[
      $
        op("Var")(M) & = E(M^2) - E(M)^2 \
              E(M^2) & = 1/5 integral_(0)^(10) (m^2 - m^3/10) dif m \
                     & = 1/5 [m^3/3 - m^(4)/40]_(0)^(10) \
                     & = #dec-to-frac(1 / 5 * (1e3 / 3 - 1e4 / 40)) \
              E(M)^2 & = 100/9 \
        op("Var")(M) & = 50/3 - 100/9 \
                     & = #dec-to-frac(50 / 3 - 100 / 9) \
                     & = #fmt-num(50 / 3 - 100 / 9)
      $
    ],
  )
]

#numed-question(
  lead: [A continuous real value X has the PDF given by
    $
      f(x) = cases(
        k(1 - x)"," & "for " 0 <= x <= 1,
        0"," & "elsewhere"
      )
    $
    find the value of the constant k. Also find the mean and the variance of X],
)[
  #answer-box()[
    $
      k integral_(0)^(1) (1 - x) dif x & = 1 \
                 k [x - x^2/2]_(0)^(1) & = 1 \
                                 k 1/2 & = 1 \
                                     k & = 2
    $

    The mean is:
    $
      E(X) & = 2 integral_(0)^(1) (x - x^2) dif x \
           & = 2 [x^2/2 - x^(3)/3] \
           & = 2 times 1/6 \
           & = 1/3
    $
    The variance is:
    $
      op("Var")(X) & = E(X^2) - E(X)^2 \
            E(X^2) & = 2 integral_(0)^(1) (x^2 - x^3) dif x \
                   & = 2 [x^3/3 - x^(4)/4] \
                   & = 2 times 1/12 \
                   & = 1/6 \
            E(X)^2 & = 1/9 \
      op("Var")(X) & = 1/6 - 1/9 \
                   & = #dec-to-frac(1 / 6 - 1 / 9)
    $
  ]
]

#numed-question(
  lead: [The lifetime of new bus engines, $T$ years, has continuous PDF
    $
      f(t) = cases(
        d/t^3"," & "if " t >= 1,
        0"," & "if " t < 1
      )
    $
    find the value of the constant $d$ hence determine the mean and standard deviation of $T$],
)[
  #answer-box()[
    $
      d integral_(1)^(oo) 1/t^(3) dif t & = 1 \
        d [- frac(1, 2 t^(2))]_(1)^(oo) \
                            d [0 + 1/2] & = 1 \
                                      d & = 2
    $

    The mean is:
    $
      E(T) & = 2 integral_(1)^(oo) 1/t^2 dif t \
           & = 2 [-1/t]_(1)^(oo) \
           & = 2 times 1 \
           & = 2
    $
    The variance is:
    $
      op("Var")(T) & = E(X^2) - E(X)^2 \
            E(T^2) & = 2 integral_(1)^(oo) 1/t dif t \
                   & = 2 lr(ln(t)|)_(1)^(oo) \
                   & = oo - 0 \
            E(T)^2 & = 4 \
      op("Var")(T) & = oo - 4 \
                   & = oo
    $
    Thus the standard deviation:
    $
      sigma & = sqrt(op("Var")(T)) \
            & = sqrt(oo) \
            & = oo quad "undefined"
    $

  ]
]

#numed-question(
  lead: [
    An archer shoots an arrow at a target.
    The distance of the arrow from the centre of the target is a random variable $X$ whose probability density function is given by
    $
      f(x) = cases(
        k(3 + 2x - x^2)"," & "if " x <= 3,
        0"," & "if " x > 3
      )
    $
    find the value of the constant $k$. Also find the mean and standard deviation of $X$],
)[
  #answer-box()[
    The lower limit of the integral is 0 since distance cannot be negative well displacement can but we're not dealing with vectors here.
    $
      k integral_(0)^(3)(3 + 2x - x^2) dif x & = 1 \
              k [3x + x^2 - x^(3)/3]_(0)^(3) & = 1 \
                                          9k & = 1 \
                                           k & = 1/9
    $

    The mean is:
    $
      E(X) & = 1/9 integral_(0)^(3)(3x + 2x^2 - x^3) dif x \
           & = 1/9 [3/2 x^2 + 2/3 x^3 - 1/4 x^(4)]_(0)^(3) \
           & = #dec-to-frac(1 / 9 * (3 / 2 * calc.pow(3, 2) + 2 / 3 * calc.pow(3, 3) - 1 / 4 * calc.pow(3, 4)))
    $

    The variance is:
    $
      op("Var")(X) & = E(X^2) - E(X)^2 \
            E(X^2) & = 1/9 integral_(0)^(3)(3x^2 + 2x^3 - x^4) dif x \
                   & = 1/9[x^3 + 1/2 x^(4) - 1/5 x^(5)]_(0)^(3) \
                   & = #dec-to-frac(1 / 9 * (calc.pow(3, 3) + 1 / 2 * calc.pow(3, 4) - 1 / 5 * calc.pow(3, 5))) \
            E(X)^2 & = 25/16 \
      op("Var")(X) & = 21/10 - 25/16 \
                   & = #dec-to-frac(21 / 10 - 25 / 16)
    $
    The standard deviation:
    $
      sigma & = sqrt(op("Var")(X)) \
            & = sqrt(43/80) \
            & = #simp-surd(43, d: 80)
    $
  ]
]

#numed-question(
  lead: [A continuous real value $X$ has the PDF given by
    $
      f(x) = cases(
        k(1 + x)"," & -1 <= x < 0,
        2k(1 - x)"," & 0 <= x <= 1,
        0"," & "elsewhere"
      )
    $
    find the value of the constant $k$. Also find the mean and the variance of $X$],
)[
  #answer-box()[
    $
      k integral_(-1)^(0)(1 + x) dif x + 2k integral_(0)^(1)(1 - x) dif x & = 1 \
                          k [x + x^2/2]_(-1)^(0) + 2k [x - x^2/2]_(0)^(1) & = 1 \
                                                        -(-1 + 1/2) k + k & = 1 \
                                                                1/2 k + k & = 1 \
                                                                        k & = 2/3
    $
    The mean is:
    $
      E(X) & = 2/3 integral_(-1)^(0)(x + x^2) dif x + 4/3 integral_(0)^(1)(x - x^2) dif x \
           & = 2/3 [x^2/2 + x^3/3]_(-1)^(0) + 4/3 [x^2/2 - x^3/3]_(0)^(1) \
           & = 2/3 [-(1/2 -1/3)] + 4/3[1/2 - 1/3] \
           & = - 1/9 + 2/9 \
           & = 1/9
    $

    The variance is:
    $
      op("Var")(X) & = E(X^2) - E(X)^2 \
            E(X^2) & = 2/3 integral_(-1)^(0)(x^2 + x^3) dif x + 4/3 integral_(0)^(1)(x^2 - x^3) dif x \
                   & = 2/3 [x^3/3 + x^4/4]_(-1)^(0) + 4/3 [x^3/3 - x^4/4]_(0)^(1) \
                   & = 2/3 [-(-1/3 + 1/4)] + 4/3[1/3 - 1/4] \
                   & = 1/18 + 1/9 \
                   & = 1/6 \
            E(X)^2 & = 1/81 \
      op("Var")(X) & = 1/6 - 1/81 \
                   & = #dec-to-frac(1 / 6 - 1 / 81)
    $
  ]
]
#numed-question(
  lead: [A continuous real value X has the PDF given by
    $
      f(x) = cases(
        e^(-x)"," & "for " x > 0,
        0"," & "elsewhere"
      )
    $
    find the mean and standard deviation of],
)[
  #sub-question(
    [$X$],
    answer: answer-box()[
      $
        E(X) = integral_(0)^(oo) x e^(-x) dif x \
      $
      Integrating by parts:
      $
        integral u dif v = u v - integral v dif u \
      $
      $
            u & = x     & quad dif v & = e^(-x) dif x \
        dif u & = dif x &     quad v & = - e^(-x)
      $
      Thus:
      $
        E(X) & = lr(-x e^(-x)|)_(0)^(oo) - integral_(0)^(oo) - e^(-x) dif x \
        // Wait a damn minute this looks like Gamma(2)
             & = Gamma(2) \
             & = 1! \
             & = 1
      $

      The variance is:
      $
        op("Var")(X) & = E(X^2) - E(X)^2 \
              E(X^2) & = integral_(0)^(oo) x^2 e^(-x) dif x \
                     & = Gamma(3) \
                     & = 2! \
                     & = 2 \
        op("Var")(X) & = 2 - 1 \
                     & = 1
      $

      The standard deviation:
      $
        sigma & = sqrt(op("Var")(X)) \
              & = sqrt(1) \
              & = 1
      $
    ],
  )
  #sub-question(
    [$Y = e^(X/2)$],
    answer: answer-box()[
      Invoking the law of the unconcious statistician:
      $
        E(Y) & = integral_(0)^(oo) e^(x/2) e^(-x) dif x \
             & = [frac(-e^(x/2), -1/2)]_(0)^(oo) \
             & = 0 + 2 \
             & = 2
      $
      $
         sigma & = sqrt(E(Y^2) - E(Y)^2) \
        E(Y^2) & = integral_(0)^(oo) e^(x) e^(-x) dif x \
               & = oo \
         sigma & = sqrt(oo - 4) quad "undefined" \
      $
    ],
  )
]


#pagebreak()

= Exercise 5
I did not use the tables for this section instead the values were computed using the Abramowitz approximation so any slight discrepancy is expected.
However I still used the four rules she gave since we'll be using tables ranging from $0 lt.eq Z lt.eq 3.9$. Nonetheless still computed CDF values for $Z$ scores greater than 3.9 but due to rounding their actual values are inconsequential.
#{
  let sx = 10000 / calc.sqrt(50)
  let za = (45000 - 50000) / (10000 / calc.sqrt(50))
  let zb = (65000 - 50000) / (10000 / calc.sqrt(50))
  let zc = (70000 - 50000) / (10000 / calc.sqrt(50))
  numed-question(
    lead: [
      The annual salaries of employees in a large company are approximately normally distributed with a mean of \$50,000 and a standard deviation of \$10,000.
      If a random sample of 50 employees is taken what is the probability that their average salary is;
    ],
  )[
    #sub-question(
      [less than \$45,000?],
      answer: answer-box()[
        The standard error for this sample is:
        $
          sigma_(overline(x)) & = sigma/sqrt(n) \
                              & = frac(10000, sqrt(50)) \
        $
        The $Z$ score for $n = 50$:
        $
          z_(a) & = frac(45000 - 50000, 10000 / sqrt(50)) \
                & approx #fmt-num(za)
        $
        $
          P(Z < #fmt-num(za)) & = 1 - P(Z < #fmt-num(-za)) \
                              & = #fmt-num(norm-cdf(-5000 / (10000 / calc.sqrt(50))))
        $
      ],
    )

    #sub-question(
      [between \$45,000 and \$65,000?],
      answer: answer-box()[
        $
          z_(b) & = frac(65000 - 50000, 10000 / sqrt(50)) \
                & approx #fmt-num(zb)
        $
        $
          P(z_(a) < Z < z_(b)) & = P(Z < z_(b)) - P(Z < z_(a)) \
                               & = P(Z < #fmt-num(zb)) - 1 + P(Z < #fmt-num(-za)) \
                               & = #fmt-num(norm-cdf(zb) - 1 + norm-cdf(-za))
        $
      ],
    )

    #sub-question(
      [more than \$70,000],
      answer: answer-box()[
        $
          z_(c) & = frac(70000 - 50000, 10000 / sqrt(50)) \
                & approx #fmt-num(zc)
        $
        $
          P(Z > z_(c)) & = 1 - P(Z < z_(c)) \
                       & = #fmt-num(1 - norm-cdf(zc))
        $
      ],
    )
  ]
}

#{
  let p = 0.13
  let sp = calc.sqrt((p * (1 - p)) / 588)
  let za = (0.14 - p) / sp
  numed-question(
    lead: [
      Library usually has 13% of its books checked out.
      Find the probability that in a sample of 588 books greater than 14% are checked out.
    ],
  )[
    #answer-box()[
      The standard deviation for this sample is given as:
      $
        sigma_(hat(p)) & = sqrt(frac(p(1 - p), n)) \
                       & = sqrt(frac(#p times (1 - #p), 588)) \
                       & = #fmt-num(sp)
      $
      The $Z$ score is:
      $
        z_(a) & = frac(0.14 - #p, #fmt-num(sp)) \
              & = #fmt-num(za)
      $
      Thus:
      $
        P(Z > #fmt-num(za)) & = 1 - P(Z < #fmt-num(za)) \
                            & = #fmt-num(1 - norm-cdf(za))
      $
    ]
  ]
}

#{
  let mean = 5
  let std = 0.02
  let za = (4.98 - mean) / std
  let zb = (5.02 - mean) / std
  let sx = std / 5
  let zc = (4.96 - mean) / sx
  let zd = (5.04 - mean) / sx
  numed-question(
    lead: [The length of similar components produced by a company are approximated by a normal distribution model with a mean of 5 cm and a standard deviation of 0.02 cm.],
  )[
    #sub-question(
      [If a component is chosen at random what is the probability that the length of this component is between 4.98 and 5.02 cm?],
      answer: answer-box()[
        The $Z$ scores are:
        $
          z_(a) & = frac(4.98 - #fmt-num(mean), #fmt-num(std)) \
                & = #fmt-num(za) \
          z_(b) & = frac(5.02 - #fmt-num(mean), #fmt-num(std)) \
                & = #fmt-num(zb)
        $

        Thus:
        $
          P(#fmt-num(za)< Z < #fmt-num(zb)) & = P(Z < #fmt-num(zb)) - P(Z < #fmt-num(za)) \
                                            & = #fmt-num(norm-cdf(zb) - 1 + norm-cdf(-za))
        $
      ],
    )

    #sub-question(
      [What is the probability that the average length of a sample of 25 component is between 4.96 and 5.04 cm?],
      answer: answer-box()[
        The standard error for this sample is:
        $
          sigma_(overline(x)) & = frac(sigma, sqrt(n)) \
                              & = sx
        $

        The $Z$ scores for this sample is:
        $
          z_(c) & = frac(4.96 - #fmt-num(mean), #fmt-num(sx)) \
                & = #fmt-num(zc) \
          z_(d) & = frac(5.04 - #fmt-num(mean), #fmt-num(sx)) \
                & = #fmt-num(zd)
        $
        Thus:
        $
          P(#fmt-num(zc)< Z < #fmt-num(zd)) & = P(Z < #fmt-num(zd)) - P(Z < #fmt-num(zc)) \
                                            & = #fmt-num(norm-cdf(zd) - 1 + norm-cdf(-zc))
        $
      ],
    )
  ]
}

#{
  let mean = 12
  let std = 2
  let sx = std / 2
  let za = (10.5 - mean) / sx
  let zb = (11 - mean) / sx
  let zc = (13 - mean) / sx
  numed-question(
    lead: [The length of life of an instrument produced by a machine has a normal distribution with a mean of 12 months and standard deviation of 2 months. Find the probability that in a random sample of 4 instrument produced by this machine, the average length of life],
  )[
    #sub-question(
      [less than 10.5 months.],
      answer: answer-box()[
        The standard error for this sample is:
        $
          sigma_(overline(x)) & = frac(sigma, sqrt(n)) \
                              & = sx
        $
        The $Z$ score for this sample is:
        $
          z_(a) & = frac(10.5 - #fmt-num(mean), #fmt-num(sx)) \
                & = #fmt-num(za) \
        $
        Thus:
        $
          P(Z < #fmt-num(za)) & = 1 - P(Z < #fmt-num(-za)) \
                              & = #fmt-num(1 - norm-cdf(-za))
        $
      ],
    )
    #sub-question(
      [between 11 and 13 months.],
      answer: answer-box()[
        The $Z$ scores for this sample are:
        $
          z_(b) & = frac(11 - #fmt-num(mean), #fmt-num(sx)) \
                & = #fmt-num(zb) \
          z_(c) & = frac(13 - #fmt-num(mean), #fmt-num(sx)) \
                & = #fmt-num(zc)
        $
        Thus:
        $
          P(#fmt-num(zb)< Z < #fmt-num(zc)) & = P(Z < #fmt-num(zc)) - P(Z < #fmt-num(zb)) \
                                            & = #fmt-num(norm-cdf(zc) - 1 + norm-cdf(-zb))
        $
      ],
    )
  ]
}

#{
  let mean = 20
  let std = 2
  let za = (19.5 - mean) / std
  let zb = (20 - mean) / std
  let zc = (22 - mean) / std
  numed-question(
    lead: [
      The time taken to assemble a car in a certain plant is a random variable having a normal distribution with a mean of 20 hours and a standard deviation of 2 hours.
      What is the probability that a car can be assembled at this plant in a period of time
    ],
  )[
    #sub-question(
      [less than 19.5 hours?],
      answer: answer-box()[
        The $Z$ score is:
        $
          z_(a) & = frac(19.5 - #fmt-num(mean), #fmt-num(std)) \
                & = #fmt-num(za) \
        $
        Thus:
        $
          P(Z < #fmt-num(za)) & = 1 - P(Z < #fmt-num(-za)) \
                              & = #fmt-num(1 - norm-cdf(-za))
        $
      ],
    )
    #sub-question(
      [between 20 and 22 hours?],
      answer: answer-box()[
        The $Z$ scores are:
        $
          z_(b) & = frac(20 - #fmt-num(mean), #fmt-num(std)) \
                & = #fmt-num(zb) \
          z_(c) & = frac(22 - #fmt-num(mean), #fmt-num(std)) \
                & = #fmt-num(zc)
        $
        Thus:
        $
          P(#fmt-num(zb)< Z < #fmt-num(zc)) & = P(Z < #fmt-num(zc)) - P(Z < #fmt-num(zb)) \
                                            & = #fmt-num(norm-cdf(zc) - 1 + norm-cdf(-zb))
        $
      ],
    )
  ]
}

#pagebreak()

= Exercise 6

#{
  let mean = 130
  let std = 5
  let variance = std * std
  let za = (140 - mean) / std
  let zb = (120 - mean) / std
  let zc = (130 - mean) / std
  let zd = (135 - mean) / std
  numed-question(
    lead: [Suppose $X tilde N(mean, variance)$. Find],
  )[
    #sub-question(
      [$P(X < 140)$],
      answer: answer-box()[
        $
          P(X < 140) & = P(Z < za) \
                     & = #fmt-num(norm-cdf(za))
        $
      ],
    )
    #sub-question(
      [$P(X > 120)$],
      answer: answer-box()[
        $
          P(X > 120) & = P(Z > zb) \
                     & = 1 - P(Z < zb) \
                     & = 1 - 1 + P(Z < #fmt-num(-zb)) \
                     & = #fmt-num(norm-cdf(-zb)) \
        $
      ],
    )
    #sub-question(
      [$P(130 < X < 135)$],
      answer: answer-box()[
        $
          P(130 < X < 135) & = P(zc < Z < zd) \
                           & = P(Z < zd) - P(Z < zc) \
                           & = #fmt-num(norm-cdf(zd) - norm-cdf(zc))
        $
      ],
    )
  ]
}

#{
  let mean = 500
  let std = 100
  let variance = std * std
  let za = (400 - mean) / std
  let zb = (620 - mean) / std
  let perc90 = norm-inv(0.9)
  let perc25 = norm-inv(0.25)
  let perc75 = norm-inv(0.75)
  let x25 = perc25 * std + mean
  let x75 = perc75 * std + mean
  let f(x) = norm-pdf(x, mean: mean, std: std)
  numed-question(
    lead: [The random variable $X$ is normally distributed with mean 500 and standard deviation 100. Find;],
  )[
    #sub-question(
      [$P(X < 400)$],
      answer: answer-box()[
        $
          P(X < 400) & = P(Z < za) \
                     & = 1 - P(Z < #fmt-num(-za)) \
                     & = #fmt-num(1 - norm-cdf(-za))
        $
      ],
    )
    #sub-question(
      [$P(X > 620)$],
      answer: answer-box()[
        $
          P(X > 620) & = P(Z > zb) \
                     & = 1 - P(Z < #fmt-num(zb)) \
                     & = #fmt-num(1 - norm-cdf(zb))
        $
      ],
    )
    #sub-question(
      [the $90^"th"$ percentile],
      answer: answer-box()[
        The  $Z$ score for the 90th percentile is $#fmt-num(perc90)$.
        To find the value of $X$
        $
          X & = (Z times sigma) + mu \
            & = #fmt-num(perc90 * std + mean)
        $
      ],
    )
    #sub-question(
      [the lower and upper quartiles. Use graphs with labels to illustrate your answers.],
      answer: answer-box()[
        The $Z$ scores for these quartiles are #fmt-num(perc25) and #fmt-num(perc75).
        Converting these to $X$:
        $
          X_(25) & = #fmt-num(x25) \
          X_(75) & = #fmt-num(x75)
        $
        #align(center)[
          #figure(
            canvas({
              import draw: *
              plot.plot(
                size: (7, 7),
                x-min: 100,
                x-max: 900,
                y-min: 0,
                y-max: 0.005,
                y-format: "sci",
                // tick-step: 0.2,
                x-tick-step: 100,
                // x-minor-tick-step: 0.05,
                // y-minor-tick-step: 0.05,
                x-grid: "both",
                y-grid: "both",
                x-label: [$X$],
                y-label: [Probability Density],
                {
                  plot.add(
                    domain: (100, 900),
                    x => (f(x)),
                    samples: 100,
                    label: "Probability Distribution",
                  )
                  // Shade Lower Quartile (X < X25)
                  plot.add-fill-between(
                    domain: (100, x25),
                    f,
                    x => 0,
                    style: (fill: green.transparentize(75%), stroke: none),
                    label: "Lower Quartile (25%)",
                  )

                  // Shade Upper Quartile (X > X75)
                  plot.add-fill-between(
                    domain: (x75, 900),
                    f,
                    x => 0,
                    style: (fill: red.transparentize(75%), stroke: none),
                    label: "Upper Quartile (75%)",
                  )
                },
              )
            }),
          )
        ]
      ],
    )
  ]
}

#numed-question(
  lead: [
    A radar unit is used to measure speeds of cars on a motorway.
    The speeds are normally distributed with a mean of 90 km/hr and a standard deviation of 10 km/hr.
    What is the probability that a car picked at random is travelling at more than 100 km/hr?
  ],
)[
  #answer-box()[
    $
      P(X > 100) & = P(Z > #fmt-num((100 - 90) / 10)) \
                 & = 1 - P(Z < #fmt-num((100 - 90) / 10)) \
                 & = 1 - #fmt-num(norm-cdf((100 - 90) / 10)) \
                 & = #fmt-num(1 - norm-cdf((100 - 90) / 10))
    $
  ]
]

#{
  let za = 0
  let zb = (70 - 50) / 15
  numed-question(
    lead: [
      For a certain type of computers, the length of time between charges of the battery is normally distributed with a mean of 50 hours and a standard deviation of 15 hours.
      John owns one of these computers and wants to know the probability that the length of time will be between 50 and 70 hours
    ],
  )[
    #answer-box()[
      $
        P(50 lt.eq X lt.eq 70) & = P(za lt.eq Z lt.eq #fmt-num(zb)) \
                               & = P(Z < #fmt-num(zb)) - P(Z < za) \
                               & = #fmt-num(norm-cdf(zb)) - #fmt-num(norm-cdf(za)) \
                               & = #fmt-num(norm-cdf(zb) - norm-cdf(za)) \
      $

    ]
  ]
}

#numed-question(
  lead: [
    Entry to a certain University is determined by a national test.
    The scores on this test are normally distributed with a mean of 500 and a standard deviation of 100.
    Tom wants to be admitted to this university and he knows that he must score better than at least 70% of the students who took the test.
    Tom takes the test and scores 585. Will he be admitted to this university?
  ],
)[
  #answer-box()[
    Tom need to be above the 70th percentile which has the $Z$ score #fmt-num(norm-inv(0.7)).
    $X$ is:
    $
      X_(70) & = #fmt-num(norm-inv(0.7)) times 100 + 500 \
             & = #fmt-num(norm-inv(0.7) * 100 + 500)
    $

    Tom will be admitted since his score is higher than this.
  ]
]

#{
  let mean = 70
  let std = 10
  let za = (80 - mean) / std
  let zb = (60 - mean) / std
  numed-question(
    lead: [
      A large group of students took a test in Physics and the final grades have a mean of 70 and a standard deviation of 10.
      If we can approximate the distribution of these grades by a normal distribution, what percent of the student;
    ],
  )[
    #sub-question(
      [scored higher than 80?],
      answer: answer-box()[
        $
          P(X > 80) & = P(Z > za) \
                    & = 1 - P(Z < za) \
                    & = #fmt-num(1 - norm-cdf(za))
        $
        #fmt-num(100 * (1 - norm-cdf(za)), d: 2)% of students scored higher than 80
      ],
    )
    #sub-question(
      [should pass the test (grades $gt.eq 60$)?],
      answer: answer-box()[
        $
          P(X > 60) & = P(Z > zb) \
                    & = 1 - P(Z < zb) \
                    & = 1 - 1 + P(Z < #fmt-num(-zb)) \
                    & = #fmt-num(norm-cdf(-zb))
        $
        #fmt-num(100 * (norm-cdf(-zb)), d: 2)% of students should pass
      ],
    )
    #sub-question(
      [should fail the test (grades $< 60$)?],
      answer: answer-box()[
        $
          P(X < 60) & = P(Z < zb) \
                    & = 1 - P(Z < #fmt-num(-zb)) \
                    & = #fmt-num(1 - norm-cdf(-zb))
        $
        #fmt-num(100 * (1 - norm-cdf(-zb)), d: 2)% of students should fail
      ],
    )
  ]
}

#{
  let variance = 0.09
  let std = calc.sqrt(variance)
  let za = (3.5 - 4) / std
  let zb = (4.4 - 4) / std
  numed-question(
    lead: [
      A machine produces bolts which are $N(4, 0.09)$ where measurements are in cm.
      Bolts are measured accurately and any bolt smaller than 3.5 cm or larger than 4.4 cm is rejected.
      Out of 500 bolts how many would be accepted?
    ],
  )[
    #answer-box()[
      $
        P(3.5 < X < 4.4) & = P(#fmt-num(za) < Z < #fmt-num(zb)) \
                         & = P(Z < #fmt-num(zb)) - P(Z < #fmt-num(za)) \
                         & = P(Z < #fmt-num(zb)) - 1 + P(Z < #fmt-num(-za)) \
                         & = #fmt-num(norm-cdf(zb) - 1 + norm-cdf(-za))
      $
      Out of 500 bolts $#fmt-num(norm-cdf(zb) - 1 + norm-cdf(-za)) times 500 = #fmt-num((norm-cdf(zb) - 1 + norm-cdf(-za)) * 500) approx 430$

    ]
  ]
}

#numed-question(
  lead: [
    Suppose $"IQ" tilde N(100, 225)$.
    A woman wants to form an Egghead society which only admits people with the top 1% IQ score.
    What should she have to set the cut-off in the test to allow this to happen?
  ],
)[
  #answer-box()[
    The top 1% is in the 99th percentile whose $Z$ score is #fmt-num(norm-inv(0.99)).
    Thus the cut off IQ should be:
    $
      "IQ" & = Z times sigma + mu \
           & = #fmt-num(norm-inv(0.99)) times #calc.sqrt(225) + 100 \
           & = #fmt-num(norm-inv(0.99) * calc.sqrt(225) + 100)
    $
  ]
]

#{
  let uperc = norm-inv(0.945)
  let lperc = norm-inv(0.08)
  let sols = solve-2x2(uperc, 1, 2.4, lperc, 1, 1.8)
  numed-question(
    lead: [
      A manufacturer does not know the mean and standard deviation of ball bearing he is producing.
      However a sieving system rejects all the bearings larger than 2.4 cm and those under 1.8 cm in diameter.
      Out of 1,000 ball bearings, 8% are rejected as too small and 5.5% as too big.
      What is the mean and standard deviation of the ball bearings produced?
    ],
  )[
    #answer-box()[
      Since 8% of ball bearing are too small 1.8cm sits at the 8th percentile with the $Z$ score #fmt-num(lperc) and 2.4cm sits at the 94.5th percentile with $Z$ score #fmt-num(uperc).
      This yields the simultaneous equations:
      $
        2.4 = #fmt-num(uperc)sigma + mu\
        1.8 = #fmt-num(lperc)sigma + mu
      $
      Solving yields:
      $
        sigma = #fmt-num(sols.at("x")) "cm"\
        mu = #fmt-num(sols.at("y")) "cm"
      $
    ]
  ]
}
#pagebreak()

= Exercise 7: Change of Variable Technique

#numed-question(
  lead: [
    A continuous random variable $X$ has the probability density function:
    $
      f(x) = cases(
        2x "," & 0 < x < 1,
        0 "," & "elsewhere"
      )
    $
    Determine the probability density function of the random variable $Y = X^2$ and state its support.
  ],
)[
  #answer-box()[
    Since $2x > 0$ between 0 and 1 the support of $X$ is $0 < x < 1$.
    Also $Y = X^2$ so the it can never take a value outside the same interval($(0,1)$ is closed under squaring /*Correct math speak?*/) making its support $0 < y < 1$
    Because $g(x) = x^2$ is strictly increasing, we can invert it cleanly :
    $
      x & = g^(-1)(y) \
        & = sqrt(y)
    $
    The derivative is then:
    $
      frac(dif x, dif y) = frac(1, 2sqrt(y))
    $
    Now getting the derivative may have jumped the gun but lemme explain probabilities are areas in a graph not heights, changing variables stretches or squishes the horizontal width of intervals.
    To get around this we start with the cumulative area which stays invariant under a transformation
    #canvas({
      import draw: *

      // --- Left Plot: f_X(x) = 2x ---
      group(name: "left", {
        // Axes
        line((-0.2, 0), (3.5, 0), mark: (end: ">"), name: "x-axis")
        line((0, -0.2), (0, 3.5), mark: (end: ">"), name: "y-axis")
        content((3.6, 0), $x$, anchor: "west")
        content((0, 3.6), $f_X(x)$, anchor: "south")

        // Shaded Area for x in [0, 0.5] -> Area = 0.5 * 0.5 * 1 = 0.25
        // Scale: 1 unit = 3cm on x, 1 unit = 1.5cm on y
        line((0, 0), (1.5, 0), (1.5, 1.5), close: true, fill: blue.lighten(75%), stroke: none)

        // PDF Line f(x) = 2x (from (0,0) to (1,2) -> scaled (3, 3))
        line((0, 0), (3, 3), stroke: (paint: blue, thickness: 1.5pt))

        // Markers & Labels
        line((1.5, 0), (1.5, 1.5), stroke: (dash: "dashed", paint: blue))
        line((3, 0), (3, 3), stroke: (dash: "dashed", paint: gray))
        content((1.5, -0.15), $0.5$, anchor: "north")
        content((3, -0.15), $1.0$, anchor: "north")
        content((-0.15, 3), $2$, anchor: "east")
        content((1.05, 0.45), text(fill: blue.darken(20%), size: 8pt)[Area = 0.25])
        content((1.5, -0.8), [*Original: $X$*])
      })

      // Arrow showing transformation
      line((4.2, 1.5), (5.5, 1.5), mark: (end: ">"), stroke: 1.5pt)
      content((4.85, 1.8), $Y = X^2$)

      // --- Right Plot: f_Y(y) = 1 ---
      group(name: "right", {
        set-origin((6.2, 0))
        // Axes
        line((-0.2, 0), (3.5, 0), mark: (end: ">"))
        line((0, -0.2), (0, 3.5), mark: (end: ">"))
        content((3.6, 0), $y$, anchor: "west")
        content((0, 3.6), $f_Y(y)$, anchor: "south")

        // Shaded Area for y in [0, 0.25] -> Area = 0.25 * 1 = 0.25
        // Scale: 1 unit = 3cm on y-axis, 1 unit = 1.5cm on height
        rect((0, 0), (0.75, 1.5), fill: green.lighten(75%), stroke: none)

        // PDF Line f(y) = 1 (from (0,1) to (1,1) -> scaled (0, 1.5) to (3, 1.5))
        line((0, 1.5), (3, 1.5), stroke: (paint: green.darken(20%), thickness: 1.5pt))

        // Markers & Labels
        line((0.75, 0), (0.75, 1.5), stroke: (dash: "dashed", paint: green.darken(20%)))
        line((3, 0), (3, 1.5), stroke: (dash: "dashed", paint: gray))
        content((0.75, -0.15), $0.25$, anchor: "north")
        content((3, -0.15), $1.0$, anchor: "north")
        content((-0.15, 1.5), $1$, anchor: "east")
        content((0.37, 2.0), text(fill: green.darken(30%), size: 8pt)[Area = 0.25], anchor: "south")
        line((0.37, 1.95), (0.37, 0.8), mark: (end: ">"), stroke: (paint: green.darken(30%), thickness: 0.8pt))
        content((1.5, -0.8), [*Transformed: $Y$*])
      })
    })
    So this leads us to CDFs which deal with area.
    $
      F_(Y)(y) & = P(g(X) lt.eq y) \
    $
    Now applying the inverse function $g^(-1)$ to both sides of the inequality inside the probality yields:
    $
      g^(-1)(g(X)) lt.eq g^(-1)(y) arrow.double.r.l X lt.eq g^(-1)(y)
    $
    Because $g$ is strictly increasing its inverse is also strictly increasing preserving the direction of $lt.eq$ since they are the exact set of outcomes for 2 reasons:
    + invertibility on the support(no ambiguity in finding the inverse)
    + order preservation due to the functions being strictly increasing
    Additionally their probabilities are identical(CDFs are the same).
    $
      F_(Y)(y) & = P(X lt.eq g^(-1)(y)) \
               & = F_(X)(g^(-1)(y))
    $
    Differentiating both sides w.r.t y using the Chain rule:
    $
      f_(y)(y) & = frac(dif, dif y)F_(x)(g^(-1)(y)) \
               & = f_(X)(g^(-1)(y)) dot frac(dif, dif y) g^(-1)(y) , quad x = g^(-1)(y) \
               & = f_(X)(g^(-1)(y)) dot frac(dif x, dif y)
    $
    If $g(x)$ were strictly decreasing the inequality sign is flipped which leads to:
    $
      P(g(X) lt.eq y) & = P(X gt.eq g^(-1)(y)) \
                      & = 1 - F_(X)(g^(-1)(y))
    $
    Differentiating:
    $
      1 - F_(X)(g^(-1)(y)) arrow.double.r -f_(X)(g^(-1)(y)) frac(dif x, dif y)
    $
    because $g(-1)$ is also decreasing the negatives cancel out so the general formula, known as the transformation formula is:
    $
      f_(Y)(y) = f_(X)(g^(-1)(y)) lr(|frac(dif x, dif y)|)
    $
    The transformation formula yields:
    $
      f_(Y)(y) & = f_(X)(g^(-1)(y)) lr(|frac(dif x, dif y)|), : 0 < y < 1 \
               & = 2 sqrt(y) dot lr(|frac(1, 2 sqrt(y))|) \
               & = 1
    $
    The probability density function is thus:
    $
      f(y) & = cases(
               1 "," & 0 < y < 1,
               0 "," & "elsewhere"
             )
    $
  ]
]

#numed-question(
  lead: [
    Let $X$ be a continuous random variable with PDF:
    $
      f(x) = cases(
        e^(-x) "," & x > 0,
        0 "," & "elsewhere"
      )
    $
    Find the PDF of $Y = ln(X)$ and specify its range.
  ],
)[
  #answer-box()[
    $
                       x & = g^(-1)(y) \
                         & = e^(y) \
      frac(dif x, dif y) & = e^(y)
    $
    Using the transformation formula:
    $
      f_(Y)(y) & = f_(X)(g^(-1)(y)) lr(|frac(dif x, dif y)|) \
               & = e^(-e^(y)) e^(y) \
               & = e^(y - e^(y))
    $

    Finding the support:
    $
      x arrow 0^(+), ln(x) arrow - oo \
      x arrow oo, ln(x) arrow oo
    $

    Thus the PDF is:
    $
      f_(Y)(y) =cases(
        e^(y - e^(y)) "," & -oo < y < oo,
        0 "," & "elsewhere"
      )
    $
  ]
]

#pagebreak()
= Exercise 8: Moment-Generating Functions (MGF)

#numed-question(
  lead: [
    A discrete random variable $X$ has the probability mass function:
    $
      P(X = x) = cases(
        1/3 "," & x = 1,
        2/3 "," & x = 2,
        0 "," & "elsewhere"
      )
    $
  ],
)[
  #sub-question(
    [Find the moment-generating function $M_(X)(t)$ of $X$.],
    answer: answer-box()[
      $
        M_(X)(t) & = sum_(x = 1)^(2) e^(t x)P(X = x) \
                 & = frac(e^(t), 3) + frac(2 e^(2t), 3) \
      $

    ],
  )
  #sub-question(
    [Use the MGF to find the mean $E(X)$ and variance $op("Var")(X)$ of $X$.],
    answer: answer-box()[
      $
        mu & = E(X) \
           & = lr(frac(dif, dif t) M_(X)(t)|)_(t = 0) \
           & = lr(frac(e^(t), 3) + frac(4 e^(2t), 3)|)_(t = 0) \
           & = 1/3 + 4/3 \
           & = 5/3
      $
      $
        op("Var")(X) & = E(X^2) - E(X)^2 \
              E(X^2) & = lr(frac(dif^2, dif t^2) M_(X)(t)|)_(t = 0) \
                     & = lr(frac(e^(t), 3) + frac(8 e^(2t), 3)|)_(t = 0) \
                     & = 1/3 + 8/3 \
                     & = 3 \
        op("Var")(X) & = 27/9 - 25/9 \
                     & = 2/9
      $
    ],
  )
]

#numed-question(
  lead: [
    The moment-generating function of a random variable $Y$ is given by:
    $
      M_(Y)(t) = e^(3t + 2t^2)
    $
    Identify the distribution of $Y$ and use the MGF to determine its mean and variance.
  ],
)[
  #answer-box()[
    $
      mu & = E(Y) \
         & = lr(frac(dif, dif t) M_(Y)(t)|)_(t = 0) \
         & = lr((3 + 4t)e^(3t + 2t^2)|)_(t = 0) \
         & = 3
    $
    $
      op("Var")(Y) & = E(Y^2) - E(Y)^2 \
            E(Y^2) & = lr(frac(dif^2, dif t^2) M_(Y)(t)|)_(t = 0) \
                   & = [(9 + 12t)e^(3t + 2t^2) + 4e^(3t + 2t^2) + (12t + 16t^2)e^(3t + 2t^2)]_(t = 0) \
                   & = 9 + 4 \
                   & = 13 \
      op("Var")(Y) & = 13 - 9 \
                   & = 4
    $

    So apparently MGFs can be pattern matched to their distributions.
    This is backed by the Uniqueness theorem.
    This pattern is that of normal distributions whose MGF is of the form:
    $
      M_(Y)(t) = e^(mu t + 1/2 sigma^2 t^2)
    $
    Which makes the distribution:
    $
      Y tilde N(3, 4)
    $
  ]
]

= Exercise 9: Named Discrete Distributions (Binomial, Poisson, Negative Binomial)

#numed-question(
  lead: [
    A factory produces light bulbs, and historical data shows that 5% of them are defective.
    A quality control inspector randomly selects a sample of 20 bulbs.
  ],
)[
  #sub-question(
    [State the distribution of the number of defective bulbs in the sample, including its parameters.],
    answer: answer-box()[
      The distribution is a Binomial distribution with $n = 20$ and $p = 0.05$
      $
        X tilde "Bin"(20, 0.05)
      $
    ],
  )
  #sub-question(
    [Calculate the probability that exactly 2 bulbs in the sample are defective.],
    answer: answer-box()[
      The PMF for a Binomial distribution is:
      $
        P(X = x) = binom(n, x)(p)^(x)(1 - p)^(n - x)
      $
      For $x = 2$:
      $
        P (X = 2) = #fmt-num(nCr(20, 2) * calc.pow(0.05, 2) * calc.pow(0.95, 18))
      $
    ],
  )
  #sub-question(
    [Calculate the probability that at least 19 bulbs are non-defective.],
    answer: answer-box()[
      $
        P("working" gt.eq 19) & = P(X lt.eq 1) \
        & = P(X = 0) + P(X = 1) \
        & = #fmt-num(nCr(20, 0) * calc.pow(0.05, 0) * calc.pow(0.95, 20))
        + #fmt-num(nCr(20, 1) * calc.pow(0.05, 1) * calc.pow(0.95, 19)) \
        & = #fmt-num(nCr(20, 0) * calc.pow(0.05, 0) * calc.pow(0.95, 20) + nCr(20, 1) * calc.pow(0.05, 1) * calc.pow(0.95, 19)) \
      $
    ],
  )
]

#numed-question(
  lead: [
    The number of customers arriving at a bank teller follows a Poisson distribution with an average rate of 4 customers per 15-minute interval.
  ],
)[
  #sub-question(
    [What is the probability that exactly 6 customers arrive in a given 15-minute interval?],
    answer: answer-box()[
      // Leave blank for student
    ],
  )
  #sub-question(
    [What is the probability that more than 2 customers arrive in a 15-minute interval?],
    answer: answer-box()[
      // Leave blank for student
    ],
  )
]

= Exercise 10: Named Continuous Distributions (Gamma & Beta)

#numed-question(
  lead: [
    The survival time $T$ (in months) of a certain electronic component follows a Gamma distribution with shape parameter $alpha = 3$ and scale parameter $beta = 2$.
  ],
)[
  #sub-question(
    [Write down the probability density function of $T$.],
    answer: answer-box()[
      // Leave blank for student
    ],
  )
  #sub-question(
    [Calculate the expected survival time and the variance of the survival time.],
    answer: answer-box()[
      // Leave blank for student
    ],
  )
]

#numed-question(
  lead: [
    A random variable $X$ follows a standard Beta distribution with parameters $alpha = 2$ and $beta = 3$.
  ],
)[
  #sub-question(
    [Find the mean and variance of $X$.],
    answer: answer-box()[
      // Leave blank for student
    ],
  )
  #sub-question(
    [Calculate $P(X < 0.5)$.],
    answer: answer-box()[
      // Leave blank for student
    ],
  )
]

= Exercise 11: Normal Approximation to the Binomial Distribution

#numed-question(
  lead: [
    A fair coin is tossed 100 times. Let $X$ be the number of heads observed.
  ],
)[
  #sub-question(
    [State the conditions required to use the normal approximation to the binomial distribution and verify if they are met.],
    answer: answer-box()[
      // Leave blank for student
    ],
  )
  #sub-question(
    [Using the normal approximation with a continuity correction, estimate the probability of getting between 45 and 55 heads, inclusive.],
    answer: answer-box()[
      // Leave blank for student
    ],
  )
]

= Exercise 12: Sums of Independent Random Variables

#numed-question(
  lead: [
    Let $X$ and $Y$ be two independent normal random variables such that $X tilde N(50, 16)$ and $Y tilde N(30, 9)$.
  ],
)[
  #sub-question(
    [Find the distribution of $W = X + Y$.],
    answer: answer-box()[
      // Leave blank for student
    ],
  )
  #sub-question(
    [Find the distribution of $V = 2X - Y$.],
    answer: answer-box()[
      // Leave blank for student
    ],
  )
  #sub-question(
    [Calculate $P(X + Y > 85)$.],
    answer: answer-box()[
      // Leave blank for student
    ],
  )
]

= Exercise 13: Hypothesis Testing for a Single Mean

#numed-question(
  lead: [
    A manufacturer claims that the mean lifetime of their batteries is 500 hours.
    A consumer protection agency tests a random sample of 36 batteries and finds a sample mean of 485 hours.
    Assume the population standard deviation is known to be $sigma = 40$ hours.
  ],
)[
  #sub-question(
    [State the null and alternative hypotheses to test if the mean lifetime is less than claimed.],
    answer: answer-box()[
      $
        H_(0): & mu = 500 \
        H_(a): & mu < 500
      $
    ],
  )
  #sub-question(
    [Calculate the appropriate test statistic.],
    answer: answer-box()[
      Since we have the population standard deviation and $n > 30$:
      $
        z & = frac(macron(x) - mu_(0), frac(sigma, sqrt(n))) \
          & = frac(485 - 500, 40/6) \
          & = #((485 - 500) / (40 / 6)) \
      $
    ],
  )
  #sub-question(
    [Using a 5% level of significance, state your conclusion in the context of the problem.],
    answer: answer-box()[
      This is a left tailed test so with $alpha = 0.05$:
      $
        z_(0.05) = -1.645
      $

      Since our test statistic falls in the rejection region at 5% level of significance there is sufficient evidence to verify the alternative hypothesis that the true mean lifetime of the batteries is less than 500 hours.
    ],
  )
]

#numed-question(
  lead: [
    A new teaching method is introduced to improve student performance.
    A random sample of 16 students taught using this method yields a mean test score of 78 with a sample standard deviation of 10.
    The historical mean score for this test is known to be 72.
    Assume the test scores are normally distributed.
  ],
)[
  #sub-question(
    [State the null and alternative hypotheses to test if the new method increases the mean score.],
    answer: answer-box()[
      $
        H_(0): mu = 72\
        H_(a): mu > 72
      $
    ],
  )
  #sub-question(
    [Calculate the appropriate test statistic and state the degrees of freedom.],
    answer: answer-box()[
      The sample size is small and we only have the sample standard deviation so we use $t$ scores:
      $
        t & = frac(macron(x) - mu, s/sqrt(n)) \
          & = frac(78 - 72, 10/4) \
          & = #((78 - 72) / (10 / 4)) \
      $
    ],
  )
  #sub-question(
    [Using a 1% level of significance, determine the critical value and state your conclusion.],
    answer: answer-box()[
      This is a right tailed test with df = 16 - 1 = 15 degrees of freedom:
      $
        t_(0.01) = 2.602
      $
      The test statistic is less than the critical value, it does not fall in the rejection region so we fail to reject the null hypothesis.
      There is insufficient evidence to conclude the new teaching method increases the mean test score above 72.
    ],
  )
]

= Exercise 14: Estimation Methods (MoM & MLE)

#numed-question(
  lead: [
    Let $X_1, X_2, dots, X_n$ be a random sample from a population with the probability density function:
    $
      f(x) = theta x^(theta - 1), quad "for " 0 < x < 1, quad theta > 0
    $
    Find:
  ],
)[
  #sub-question(
    [The Method of Moments (MoM) estimator for $theta$.],
    answer: answer-box()[
      // Leave blank for student
    ],
  )
  #sub-question(
    [The Maximum Likelihood Estimator (MLE) for $theta$.],
    answer: answer-box()[
      // Leave blank for student
    ],
  )
]

#numed-question(
  lead: [
    Suppose $X_1, X_2, dots, X_n$ is a random sample from an exponential distribution with parameter $lambda$, having PDF:
    $
      f(x) = lambda e^(-lambda x), quad "for " x > 0
    $
    Show that the Maximum Likelihood Estimator for $lambda$ is $hat(lambda) = 1 / bar(X)$.
  ],
)[
  #answer-box()[
    // Leave blank for student
  ]
]

= Exercise 15: Confidence Intervals & Difference of Two Means

#numed-question(
  lead: [
    A random sample of 16 tires is tested for tread life. The sample mean is 45,000 miles and the sample standard deviation is 3,000 miles.
    Assuming tread life is normally distributed, construct a 95% confidence interval for the true mean tread life of this type of tire.
  ],
)[
  #answer-box()[
    Since the population standard deviation $sigma$ is unknown and $n = 16$, we use a $t$-distribution with $"df" = n - 1 = 15$:
    $
      t & = frac(macron(x) - mu, s / sqrt(n))
    $

    For a $95\%$ confidence level, $1 - alpha = 0.95 arrow.r alpha = 0.05$, so $alpha / 2 = 0.025$. From the $t$-table at $"df" = 15$, $t_(0.025) = 2.131$.

    $
       macron(x) - t_(alpha/2) frac(s, sqrt(n)) & < mu < macron(x) + t_(alpha/2) frac(s, sqrt(n)) \
      45,000 - 2.131 times frac(3000, sqrt(16)) & < mu < 45,000 + 2.131 times frac(3000, sqrt(16)) \
                              45,000 - 1,598.25 & < mu < 45,000 + 1,598.25 \
                                      43,401.75 & < mu < 46,598.25
    $
  ]
]

#numed-question(
  lead: [
    Two different teaching methods are being compared.
    Method A is used on a random sample of 12 students, yielding a mean test score of 82 with a standard deviation of 5.
    Method B is used on a random sample of 15 students, yielding a mean test score of 78 with a standard deviation of 6.
    Assuming the population variances are equal, test at the 5% significance level whether there is a significant difference in the mean scores of the two methods.
  ],
)[
  #sub-question(
    [State the null and alternative hypotheses.],
    answer: answer-box()[
      $
        H_0: & mu_A = mu_B \
        H_a: & mu_A != mu_B
      $
    ],
  )
  #sub-question(
    [Calculate the pooled sample variance and the test statistic.],
    answer: answer-box()[
      Given $n_A = 12, macron(x)_A = 82, s_A = 5$ and $n_B = 15, macron(x)_B = 78, s_B = 6$:
      $
        s_p^2 & = frac((n_A - 1)s_A^2 + (n_B - 1)s_B^2, n_A + n_B - 2) \
              & = frac((12 - 1)(5^2) + (15 - 1)(6^2), 12 + 15 - 2) \
              & = frac(11(25) + 14(36), 25) \
              & = frac(275 + 504, 25) = frac(779, 25) = 31.16
      $

      $
        t & = frac(macron(x)_A - macron(x)_B, sqrt(s_p^2 (1/n_A + 1/n_B))) \
          & = frac(82 - 78, sqrt(31.16 (1/12 + 1/15))) \
          & = frac(4, sqrt(31.16 (0.15))) \
          & = frac(4, sqrt(4.674)) \
          & = frac(4, 2.1619) approx 1.850
      $
    ],
  )
  #sub-question(
    [State your conclusion in the context of the problem.],
    answer: answer-box()[
      This is a two-tailed test ($H_a: mu_A != mu_B$) with $"df" = 12 + 15 - 2 = 25$ and $alpha = 0.05$ (two-tail $0.05$, or one-tail $0.025$). From the $t$-table:
      $
        t_(0.025) = plus.minus 2.060
      $
      Since our test statistic $t = 1.850$ falls between $-2.060$ and $2.060$ ($|1.850| < 2.060$), it does not fall in the rejection region, so we fail to reject $H_0$.

      At the 5% level of significance, there is insufficient evidence to conclude that there is a significant difference in the mean test scores between Method A and Method B.
    ],
  )
]

#numed-question(
  lead: [
    A bank wishing to determine the average amount of time a customer must wait to be served took a random sample of 100 customers and found that the mean waiting time was 7.2 minutes.
    Assuming $sigma = 15$ minutes.
    Find the 90 % confidence interval estimate of the mean waiting time for all the banks customers.
  ],
)[
  #answer-box()[
    Since $n$ is large and we know the population standard deviation, we use the $z$-score rather than the $t$-score.
    At a 0.90 confidence level, $alpha = 0.10$, hence $alpha/2 = 0.05$.
    The cumulative area to the left is $1 - 0.05 = 0.95$, which gives a critical value of $z_(0.05) = 1.645$ by interpolation.

    The standard error is:
    $
      sigma_(macron(x)) & = frac(sigma, sqrt(n)) \
                        & = 15/10 \
                        & = 1.5
    $

    The margin of error is thus:
    $
      E & = z_(alpha/2) times sigma_(macron(x)) \
        & = 1.645 times 1.5 \
        & = #fmt-num(1.645 * 1.5)
    $

    The confidence interval is thus:
    $
      #fmt-num(7.2 - (1.645 * 1.5)) < mu < #fmt-num(7.2 + (1.645 * 1.5))
    $
  ]
]

= Exercise 16: Testing Variances (Chi-Square & F-Test)

#numed-question(
  lead: [
    A machine is supposed to fill bottles with a variance of no more than $0.01 "liters"^2$.
    A random sample of 20 bottles yields a sample variance of $0.015 text"liters"^2$.
    Test at the $alpha = 0.05$ level of significance whether the machine is operating outside its specifications (i.e., variance is greater than 0.01).
  ],
)[
  #answer-box()[
    // I doubt we need to state the null and alternative hypotheses here nonetheless
    $
      H_(0): & sigma^2 = 0.01 \
      H_(a): & sigma^2 > 0.01
    $
    Our test statistic is:
    $
      chi^2 & = frac((n - 1) s^2, sigma^2) \
            & = frac(19 times 0.015, 0.01) \
            & = #fmt-num((19 * 0.015) / 0.01)
    $
    The critical value is $chi_(0.05)^2 = 30.144$ since our test statistic is less than this critical value we fail to reject the null hypothesis concluding.
    We therefore conclude at 5% level of significance there is insufficient evidence to prove the machines filling variance is greater than $0.01 "liters"^2$
  ]
]

#numed-question(
  lead: [
    Two different manufacturing processes produce steel rods.
    A sample of 10 rods from Process 1 has a sample variance of $4.5 "mm"^2$.
    A sample of 12 rods from Process 2 has a sample variance of $2.1 "mm"^2$.
    Test the hypothesis at the 5% significance level that the variance of Process 1 is greater than that of Process 2.
  ],
)[
  #sub-question(
    [State the hypotheses and identify the test statistic distribution.],
    answer: answer-box()[
      $
        H_0: & sigma_1^2 = sigma_2^2 \
        H_a: & sigma_1^2 > sigma_2^2
      $
      Since we are comparing two sample variances from independent samples, the test statistic follows an *$F$-distribution* with numerator degrees of freedom $"df"_1 = n_1 - 1 = 9$ and denominator degrees of freedom $"df"_2 = n_2 - 1 = 11$.
    ],
  )
  #sub-question(
    [Compute the F-statistic and state the decision rule.],
    answer: answer-box()[
      $
        F & = frac(s_1^2, s_2^2) \
          & = frac(4.5, 2.1) \
          & approx 2.143
      $

      This is a right-tailed test ($H_a: sigma_1^2 > sigma_2^2$) at $alpha = 0.05$ with $"df"_1 = 9$ and $"df"_2 = 11$. From the $F$-table, the critical value is:
      $
        F_(0.05)(9, 11) = 2.90
      $
      Reject $H_0$ if $F > 2.90$; otherwise, fail to reject $H_0$.

      Since $F = 2.143 < 2.90$, we *fail to reject $H_0$*. At the 5% significance level, there is insufficient evidence to conclude that the variance of Process 1 is greater than that of Process 2.
    ],
  )
]

= Exercise 17: Analysis of Variance (ANOVA)

#numed-question(
  lead: [
    An agricultural experiment was conducted to compare the effectiveness of three different fertilizers on crop yield.
    The following data represents the yield (in kg) for 4 randomly selected plots per fertilizer:
    #align(center)[
      #table(
        columns: 4,
        align: center,
        "Plot", "Fertilizer A", "Fertilizer B", "Fertilizer C",
        "1", "12", "18", "10",
        "2", "15", "20", "11",
        "3", "14", "19", "12",
        "4", "13", "17", "9",
      )
    ]
  ],
)[
  #sub-question(
    [Calculate the Sum of Squares for Treatments (SSTr), Sum of Squares for Error (SSE), and Total Sum of Squares (SST).],
    answer: answer-box()[
      // Leave blank for student
    ],
  )
  #sub-question(
    [Construct the complete One-Way ANOVA table.],
    answer: answer-box()[
      // Leave blank for student
    ],
  )
  #sub-question(
    [Test at $alpha = 0.05$ whether there is a significant difference in the mean yields among the three fertilizers.],
    answer: answer-box()[
      // Leave blank for student
    ],
  )
]

= Exercise 18: Multiple Regression

#numed-question(
  lead: [
    A real estate analyst is modeling the price of a house ($Y$, in thousands of dollars) based on its size ($X_1$, in hundreds of square feet) and its age ($X_2$, in years).
    Using a sample of 20 houses, the estimated multiple regression equation is:
    $
      hat(Y) = 50 + 15 X_1 - 2 X_2
    $
    The Total Sum of Squares (SST) is 1200, and the Regression Sum of Squares (SSR) is 900.
  ],
)[
  #sub-question(
    [Interpret the meaning of the coefficients 15 and -2 in the context of this problem.],
    answer: answer-box()[
      // Leave blank for student
    ],
  )
  #sub-question(
    [Calculate the coefficient of determination ($R^2$) and the adjusted $R^2$. Interpret the $R^2$ value.],
    answer: answer-box()[
      // Leave blank for student
    ],
  )
  #sub-question(
    [Construct the ANOVA table for this multiple regression model and test the overall significance of the model at $alpha = 0.05$.],
    answer: answer-box()[
      // Leave blank for student
    ],
  )
]
