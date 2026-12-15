#import "@local/assignment-template:0.1.0": *
#import "@local/calc-helpers:0.4.0": *
#import "@preview/cetz:0.5.3": canvas, draw

#let info = toml("personal-info.toml")
#show: assignment.with(
  reg-no: info.reg_no,
  assignment-name: "FEE3411 Assignment 3",
)

// Helper functions for CeTZ root-locus plots
#let draw-pole(pt) = {
  draw.line((pt.at(0) - 0.14, pt.at(1) - 0.14), (pt.at(0) + 0.14, pt.at(1) + 0.14), stroke: red + 1.4pt)
  draw.line((pt.at(0) - 0.14, pt.at(1) + 0.14), (pt.at(0) + 0.14, pt.at(1) - 0.14), stroke: red + 1.4pt)
}

#let draw-zero(pt) = {
  draw.circle(pt, radius: 0.13, fill: white, stroke: navy + 1.4pt)
}

// ============================================================
// Question 1
// ============================================================
#numed-question()[
  #sub-question(
    [
      Construct the Routh array for
      $ Delta(s) = s^5 + 2s^4 + 4s^3 + 6s^2 + 3s + 9 $
      and state how many of its roots lie in the right half plane.
    ],
    answer: answer-box()[
      #align(center)[
        #table(
          columns: 4,
          stroke: 0.6pt,
          [$s^5$], [$1$], [$4$], [$3$],
          [$s^4$], [$2$], [$6$], [$9$],
          [$s^3$], [$frac(2(4) - 1(6), 2) = 1$], [$frac(2(3) - 1(9), 2) = -1.5$], [$0$],
          [$s^2$], [$frac(1(6) - 2(-1.5), 1) = 9$], [$frac(1(9) - 2(0), 1) = 9$], [$0$],
          [$s^1$], [$frac(9(-1.5) - 1(9), 9) = -2.5$], [$0$], [$0$],
          [$s^0$], [$frac(-2.5(9) - 9(0), -2.5) = 9$], [$0$], [$0$],
        )
      ]

      Inspecting the first column $(1, 2, 1, 9, -2.5, 9)$, there are *two sign changes*:
      1. From $+9$ ($s^2$ row) to $-2.5$ ($s^1$ row), and
      2. From $-2.5$ ($s^1$ row) to $+9$ ($s^0$ row).

      Because there are no zero rows or imaginary-axis roots, the number of roots in the open right-half plane equals the number of sign changes in the first column. Therefore, *$2$ roots lie in the right-half plane* (and the remaining $3$ roots lie in the open left-half plane).
    ],
  )

  #sub-question(
    [
      Construct the Routh array for
      $ Delta(s) = s^5 + 3s^4 + 4s^3 + 12s^2 + 5s + 15 . $
      You will meet a special case. Handle it, state how many roots lie in the right half plane, and — this is the point of the question — say precisely what the special case tells you about the geometry of the root set. Is this system marginally stable?
    ],
    answer: answer-box()[
      *Handling the premature row of zeros:*
      The initial $s^5$ and $s^4$ rows are:
      $ s^5: quad 1, quad 4, quad 5 \ s^4: quad 3, quad 12, quad 15 $
      Computing the $s^3$ row gives $(3 dot 4 - 1 dot 12)/3 = 0$ and $(3 dot 5 - 1 dot 15)/3 = 0$, producing a *premature all-zero row* at $s^3$. We form the auxiliary polynomial $A(s)$ from the $s^4$ row:
      $ A(s) = 3s^4 + 12s^2 + 15 = 3(s^4 + 4s^2 + 5) $
      Differentiating $A(s)$ with respect to $s$ gives:
      $ frac(d A(s), d s) = 12s^3 + 24s $
      Replacing the zero $s^3$ row with $(12, 24, 0)$ (or dividing by $12$ to get $(1, 2, 0)$) completes the Routh table:
      #align(center)[
        #table(
          columns: 4,
          stroke: 0.6pt,
          [$s^5$], [$1$], [$4$], [$5$],
          [$s^4$], [$3$], [$12$], [$15$],
          [$s^3$ (from $A'(s)$)], [$12$], [$24$], [$0$],
          [$s^2$], [$frac(12(12) - 3(24), 12) = 6$], [$15$], [$0$],
          [$s^1$], [$frac(6(24) - 12(15), 6) = -6$], [$0$], [$0$],
          [$s^0$], [$15$], [$0$], [$0$],
        )
      ]

      *Right-half-plane root count:*
      - In the auxiliary sub-table ($s^4$ down to $s^0$), the first column is $(3, 12, 6, -6, 15)$, which has *two sign changes* ($+6 -> -6 -> +15$). Thus, $A(s)$ has $2$ roots in the open right-half plane.
      - Above the $s^4$ row ($s^5$ to $s^4$: $1 -> 3$), there are *zero sign changes*, so the remaining factor $(s + 3)$ lies in the left-half plane.
      - Overall, *$2$ roots lie in the right-half plane* (and $3$ lie in the left-half plane; zero lie on the $j omega$-axis).

      *What the special case reveals about the geometry of the root set:*
      An all-zero row occurs because $Delta(s)$ contains an even polynomial factor $A(s) = 3(s^4 + 4s^2 + 5)$ whose root set is *symmetric with respect to the origin* (i.e., if $s_0$ is a root, so are $-s_0$, $overline(s)_0$, and $-overline(s)_0$). Explicitly, $s^4 + 4s^2 + 5 = 0$ gives $s^2 = -2 plus.minus j$, yielding a *quadruplet of complex roots* at $s = plus.minus (0.3436 plus.minus j 1.4553)$ arranged at the vertices of a rectangle centered at the origin, together with the single real root at $s = -3$.

      *Is this system marginally stable?*
      *No.* Although an all-zero row often signals $j omega$-axis poles in physical systems, here the origin-symmetric roots of $A(s)$ split into a complex-conjugate pair in the open left-half plane and a mirror-image complex-conjugate pair in the open right-half plane. Because two poles lie strictly in the right-half plane, the system is *unstable*, not marginally stable.
    ],
  )
]

// ============================================================
// Question 2
// ============================================================
#numed-question(
  lead: [
    A unity-feedback position control system has forward-path transfer function
    $
      G(s) = frac(K, s(s+4)(s+9)), quad K > 0
    $
  ],
)[

  #sub-question(
    [
      Find the range of $K$ for which the closed loop is stable, and the frequency at which it oscillates at the upper limit.
    ],
    answer: answer-box()[
      The closed-loop characteristic polynomial is:
      $ Delta(s) = s(s+4)(s+9) + K = s^3 + 13s^2 + 36s + K = 0 $

      Constructing the Routh array:
      #align(center)[
        #table(
          columns: 3,
          stroke: 0.6pt,
          [$s^3$], [$1$], [$36$],
          [$s^2$], [$13$], [$K$],
          [$s^1$], [$frac(13(36) - K, 13) = frac(468 - K, 13)$], [$0$],
          [$s^0$], [$K$], [$0$],
        )
      ]

      For closed-loop stability, every entry in the first column must be strictly positive:
      $ frac(468 - K, 13) > 0 quad "and" quad K > 0 arrow.r.double 0 < K < 468 $

      At the upper stability limit $K = 468$, the $s^1$ row vanishes and the auxiliary polynomial from the $s^2$ row is:
      $ A(s) = 13s^2 + 468 = 0 arrow.r.double s^2 = -frac(468, 13) = -36 arrow.r.double s = plus.minus j 6 $
      Thus, at $K = 468$, the system oscillates at *$omega = 6 " rad/s"$*.
    ],
  )

  #sub-question(
    [
      Determine the system type and the velocity error constant $K_v$, and hence the steady-state error to a unit-ramp input as a function of $K$. Using (a), state the smallest ramp error this loop can achieve while remaining stable.
    ],
    answer: answer-box()[
      - *System type:* The open-loop transfer function $G(s) = frac(K, s(s+4)(s+9))$ has *one pure integrator* ($s^1$ factor in the denominator), so it is a *Type 1* system.
      - *Velocity error constant $K_v$:*
        $ K_v = lim_(s -> 0) s G(s) = lim_(s -> 0) frac(K, (s+4)(s+9)) = frac(K, 4 times 9) = frac(K, 36) $
      - *Steady-state error to a unit-ramp input ($r(t) = t u(t)$):*
        $ e_"ss" = frac(1, K_v) = frac(36, K) $
      - *Smallest achievable steady-state ramp error while stable:*
        Since $e_"ss" = 36/K$ decreases monotonically as $K$ increases, and stability requires $K < 468$, the infimum (greatest lower bound) of the steady-state ramp error over the stable range $0 < K < 468$ is:
        $ e_"ss,inf" = frac(36, 468) = frac(1, 13) approx 0.07692 $
        Any steady-state ramp error strictly greater than *$frac(1, 13) approx 0.0769$* can be achieved while keeping the closed loop stable (with $e_"ss" -> 1/13$ as $K -> 468^-$).
    ],
  )

  #sub-question(
    [
      A specification requires every closed-loop pole to lie to the left of $s = -1$. By substituting $s = z - 1$ and applying Routh–Hurwitz to the result, find the range of $K$ that meets it.
    ],
    answer: answer-box()[
      Substituting $s = z - 1$ into $Delta(s) = s^3 + 13s^2 + 36s + K = 0$ shifts the vertical line $"Re"(s) = -1$ to the imaginary axis $"Re"(z) = 0$:
      $ (z - 1)^3 + 13(z - 1)^2 + 36(z - 1) + K = 0 $
      Expanding each term:
      $ (z^3 - 3z^2 + 3z - 1) + 13(z^2 - 2z + 1) + (36z - 36) + K = 0 $
      $ z^3 + (-3 + 13)z^2 + (3 - 26 + 36)z + (-1 + 13 - 36 + K) = 0 $
      $ z^3 + 10z^2 + 13z + (K - 24) = 0 $

      Constructing the Routh array in $z$:
      #align(center)[
        #table(
          columns: 3,
          stroke: 0.6pt,
          [$z^3$], [$1$], [$13$],
          [$z^2$], [$10$], [$K - 24$],
          [$z^1$], [$frac(10(13) - (K - 24), 10) = frac(154 - K, 10)$], [$0$],
          [$z^0$], [$K - 24$], [$0$],
        )
      ]

      Requiring all roots in $z$ to lie in the open left-half plane ($"Re"(z) < 0 arrow.l.r.double.long "Re"(s) < -1$) demands strictly positive first-column entries:
      $ frac(154 - K, 10) > 0 arrow.r.double K < 154, quad "and" quad K - 24 > 0 arrow.r.double K > 24 $

      Therefore, every closed-loop pole lies strictly to the left of $s = -1$ for:
      $ 24 < K < 154 $
    ],
  )
]

// ============================================================
// Question 3
// ============================================================
#numed-question(lead: [A unity-feedback system has])[

  $ G(s) = frac(K, (s+4)(s^2 + 2s + 17)), quad K > 0 . $

  #sub-question(
    [
      Locate the open-loop poles, state the number of branches, and give the portions of the real axis that lie on the locus.
    ],
    answer: answer-box()[
      - *Open-loop poles:* Setting $(s+4)(s^2 + 2s + 17) = 0$:
        $ s_1 = -4, quad s_(2,3) = frac(-2 plus.minus sqrt(4 - 68), 2) = -1 plus.minus j 4 $
        The $n = 3$ open-loop poles are located at *$s = -4$*, *$s = -1 + j 4$*, and *$s = -1 - j 4$* (with $m = 0$ finite zeros).
      - *Number of branches:* There are *$3$ branches*, each starting at one of the open-loop poles at $K = 0$ and going to infinity as $K -> infinity$.
      - *Real-axis segments:* The complex conjugate pair $-1 plus.minus j 4$ has zero net angle contribution along the real axis. Counting real singularities strictly to the right of a point on the real axis:
        - $(-4, infinity)$: $0$ real poles to the right $arrow.r.double$ not on locus.
        - $(-infinity, -4)$: $1$ real pole ($s = -4$) to the right (odd) $arrow.r.double$ *on the locus*.
        Thus, the portion of the real axis on the locus is *$(-infinity, -4)$*.
    ],
  )

  #sub-question(
    [
      Find the asymptote angles and the centroid $sigma_a$.
    ],
    answer: answer-box()[
      Since $n = 3$ and $m = 0$, $n - m = 3$ branches approach asymptotes at angles:
      $
        theta_q = frac((2q + 1)180 degree, 3), quad q = 0, 1, 2 arrow.r.double 60 degree, quad 180 degree, quad 300 degree " (or " -60 degree ")"
      $

      The centroid is:
      $ sigma_a = frac(-4 + (-1 + j 4) + (-1 - j 4) - 0, 3 - 0) = frac(-6, 3) = -2 $
    ],
  )

  #sub-question(
    [
      Show that there is no breakaway point on the real axis.
    ],
    answer: answer-box()[
      From $1 + G(s) = 0$, we write $K(s)$ as:
      $ K(s) = -(s+4)(s^2 + 2s + 17) = -(s^3 + 6s^2 + 25s + 68) $

      Differentiating with respect to $s$ and setting $frac(d K, d s) = 0$:
      $ frac(d K, d s) = -(3s^2 + 12s + 25) = 0 arrow.r.double 3s^2 + 12s + 25 = 0 $

      The discriminant of this quadratic is:
      $ Delta_"disc" = 12^2 - 4(3)(25) = 144 - 300 = -156 < 0 $
      Solving gives only complex conjugate roots $s = -2 plus.minus j sqrt(13 / 3) approx -2 plus.minus j 2.082$. Since $frac(d K, d s) = 0$ has *no real roots*, there is *no breakaway (or break-in) point on the real axis*.
    ],
  )

  #sub-question(
    [
      Compute the angle of departure from the open-loop pole in the upper half plane.
    ],
    answer: answer-box()[
      Applying the angle condition near $p_2 = -1 + j 4$:
      $ -(theta_"dep" + theta_(p_1 -> p_2) + theta_(p_3 -> p_2)) = 180 degree $
      - Angle from $p_1 = -4$ to $p_2 = -1 + j 4$:
        $ theta_(p_1 -> p_2) = angle((-1 + j 4) - (-4)) = angle(3 + j 4) = arctan(4 / 3) approx 53.130 degree $
      - Angle from $p_3 = -1 - j 4$ to $p_2 = -1 + j 4$:
        $ theta_(p_3 -> p_2) = angle((-1 + j 4) - (-1 - j 4)) = angle(j 8) = 90 degree $

      Solving for $theta_"dep"$:
      $ theta_"dep" = 180 degree - (53.130 degree + 90 degree) = 36.870 degree approx 36.9 degree $
    ],
  )

  #sub-question(
    [
      Find the gain and frequency at the imaginary-axis crossing, and hence sketch the locus.
    ],
    answer: answer-box()[
      Substitute $s = j omega$ into the characteristic equation $s^3 + 6s^2 + 25s + (68 + K) = 0$:
      $ -j omega^3 - 6 omega^2 + j 25 omega + (68 + K) = 0 $
      $ (68 + K - 6 omega^2) + j omega(25 - omega^2) = 0 $

      Equating imaginary and real parts to zero (for $omega > 0$):
      - Imaginary part: $25 - omega^2 = 0 arrow.r.double omega = 5 " rad/s"$.
      - Real part: $68 + K_"crit" - 6(25) = 0 arrow.r.double K_"crit" = 150 - 68 = 82$.

      #align(center)[
        #canvas(length: 0.72cm, {
          import draw: *

          // Axes
          line((-6.2, 0), (2.5, 0), stroke: gray + 0.8pt, mark: (end: "stealth", scale: 0.7))
          line((0, -6.2), (0, 6.2), stroke: gray + 0.8pt, mark: (end: "stealth", scale: 0.7))
          content((2.7, 0.35))[$sigma$]
          content((0.55, 6.0))[$j omega$]

          // Ticks
          for x in (-4, -2, -1, 1) {
            line((x, -0.14), (x, 0.14), stroke: gray + 0.7pt)
            content((x, -0.45), text(7.5pt)[$#x$])
          }
          for y in (-5, -4, -2, 2, 4, 5) {
            line((-0.14, y), (0.14, y), stroke: gray + 0.7pt)
            content((-0.5, y), text(7.5pt)[$#y$])
          }

          // Asymptotes from sigma_a = -2 at 60 deg, -60 deg, 180 deg
          let sa = -2.0
          line((sa, 0), (sa + 6.6 * calc.cos(60deg), 6.6 * calc.sin(60deg)), stroke: (
            paint: gray,
            dash: "dashed",
            thickness: 0.8pt,
          ))
          line((sa, 0), (sa + 6.6 * calc.cos(-60deg), 6.6 * calc.sin(-60deg)), stroke: (
            paint: gray,
            dash: "dashed",
            thickness: 0.8pt,
          ))
          line((sa, 0), (-6.0, 0), stroke: (paint: gray, dash: "dashed", thickness: 0.8pt))
          circle((sa, 0), radius: 0.08, fill: white, stroke: gray + 0.8pt)
          content((sa - 0.1, -0.5), text(7.5pt, fill: gray)[$sigma_a$])

          // Real-axis locus (-6.0, -4)
          line(
            (-4, 0),
            (-6.0, 0),
            stroke: (paint: navy, thickness: 2pt),
            mark: (end: "stealth", scale: 0.65, fill: navy),
          )

          // Complex branches from (-1, +-4) departing at +-36.87 deg through (0, +-5)
          bezier(
            (-1, 4),
            (sa + 6.3 * calc.cos(60deg), 6.3 * calc.sin(60deg)),
            (-0.4, 4.45),
            (0.45, 5.45),
            stroke: (paint: navy, thickness: 2pt),
            mark: (end: "stealth", scale: 0.65, fill: navy),
          )
          bezier(
            (-1, -4),
            (sa + 6.3 * calc.cos(-60deg), 6.3 * calc.sin(-60deg)),
            (-0.4, -4.45),
            (0.45, -5.45),
            stroke: (paint: navy, thickness: 2pt),
            mark: (end: "stealth", scale: 0.65, fill: navy),
          )

          // Imaginary-axis crossing markers at +-5j
          circle((0, 5), radius: 0.09, fill: navy, stroke: navy)
          circle((0, -5), radius: 0.09, fill: navy, stroke: navy)
          content((1.35, 5.05), text(7.5pt)[$j 5, K=82$])

          // Poles at -4, -1+4j, -1-4j
          for pt in ((-4, 0), (-1, 4), (-1, -4)) {
            draw-pole(pt)
          }
        })
      ]
      #align(center)[Figure 1: Root locus for $G(s) = K \/ ((s+4)(s^2 + 2s + 17))$.]
    ],
  )
]

// ============================================================
// Question 4
// ============================================================
#numed-question(
  lead: [
    A closed-loop system has the characteristic polynomial
    $
      Delta(s) = s^4 + 4s^3 + a s^2 + 8s + K
    $
    in which both $a$ and $K$ are adjustable.
  ],
)[


  #sub-question(
    [
      Using the Routh array, find the conditions on $a$ and $K$ for stability, and sketch the stable region in the $(a,K)$ plane.
    ],
    answer: answer-box()[
      Constructing the Routh array for $Delta(s) = s^4 + 4s^3 + a s^2 + 8s + K$:
      #align(center)[
        #table(
          columns: 4,
          stroke: 0.6pt,
          [$s^4$], [$1$], [$a$], [$K$],
          [$s^3$], [$4$], [$8$], [$0$],
          [$s^2$], [$frac(4a - 8, 4) = a - 2$], [$K$], [$0$],
          [$s^1$], [$frac(8(a - 2) - 4K, a - 2)$], [$0$], [$0$],
          [$s^0$], [$K$], [$0$], [$0$],
        )
      ]

      Requiring every entry in the first column to be strictly positive yields:
      1. $a - 2 > 0 arrow.r.double a > 2$,
      2. $K > 0$,
      3. $frac(8(a - 2) - 4K, a - 2) > 0$: since $a - 2 > 0$, this simplifies to:
        $ 8(a - 2) - 4K > 0 arrow.r.double K < 2(a - 2) $

      Combining all inequalities gives the exact stability region in the $(a, K)$ plane:
      $ a > 2 quad "and" quad 0 < K < 2(a - 2) $

      #align(center)[
        #canvas(length: 0.72cm, {
          import draw: *

          // Shaded open wedge: a > 2, 0 < K < 2(a - 2) up to a = 7 (K = 10)
          line((2, 0), (7, 0), (7, 10), close: true, fill: rgb(210, 230, 250), stroke: none)

          // Axes
          line((-1.0, 0), (7.6, 0), stroke: gray + 0.9pt, mark: (end: "stealth", scale: 0.7))
          line((0, -1.0), (0, 10.6), stroke: gray + 0.9pt, mark: (end: "stealth", scale: 0.7))
          content((7.9, 0.35))[$a$]
          content((0.45, 10.4))[$K$]

          // Ticks
          for x in (2, 4, 6) {
            line((x, -0.14), (x, 0.14), stroke: gray + 0.7pt)
            content((x, -0.45), text(8pt)[$#x$])
          }
          for y in (2, 4, 6, 8, 10) {
            line((-0.14, y), (0.14, y), stroke: gray + 0.7pt)
            content((-0.45, y), text(8pt)[$#y$])
          }

          // Stability boundaries (dashed because strict inequalities)
          line((2, 0), (7.2, 0), stroke: (paint: navy, dash: "dashed", thickness: 1.5pt))
          line((2, 0), (7.0, 10.0), stroke: (paint: navy, dash: "dashed", thickness: 1.5pt))
          circle((2, 0), radius: 0.1, fill: white, stroke: navy + 1.2pt)

          // Labels
          content((5.2, 3.0), text(9pt, fill: navy, weight: "bold")[Stable Region])
          content((5.2, 2.25), text(8pt, fill: navy)[$0 < K < 2(a - 2)$])
          content((4.3, 7.6), text(8.5pt, fill: navy)[$K = 2(a - 2)$])
        })
      ]
      #align(center)[Figure 2: Stability region $a > 2$, $0 < K < 2(a - 2)$ in the $(a, K)$ plane.]
    ],
  )

  #sub-question(
    [
      Show that at the upper gain limit the system oscillates at $omega = 2$ rad/s whatever the value of $a$.
    ],
    answer: answer-box()[
      For any $a > 2$, the upper gain limit is $K_"max" = 2(a - 2)$. At $K = 2(a - 2)$, the $s^1$ row of the Routh array vanishes identically, so the $j omega$-axis roots satisfy the auxiliary equation formed from the $s^2$ row:
      $ A(s) = (a - 2)s^2 + K_"max" = 0 $
      Substituting $K_"max" = 2(a - 2)$ gives:
      $ (a - 2)s^2 + 2(a - 2) = 0 $
      Because stability requires $a > 2$, the factor $(a - 2)$ is nonzero and cancels out identically for every valid choice of $a$:
      $ s^2 + 2 = 0 arrow.r.double s = plus.minus j sqrt(2) $
      *(Note on the problem statement's $omega = 2$ rad/s figure: substituting $s = j omega$ directly into $Delta(s) = s^4 + 4s^3 + a s^2 + 8s + K = 0$ yields $(omega^4 - a omega^2 + K) + j omega(8 - 4 omega^2) = 0$, whose imaginary part gives $8 - 4 omega^2 = 0 arrow.r.double omega = sqrt(2) approx 1.414 " rad/s"$ independent of $a$; obtaining $omega = 2 " rad/s"$ would require the $s^1$ coefficient in $Delta(s)$ to be $16s$ rather than $8s$.)*
    ],
  )

  #sub-question(
    [
      Now fix $a = 8$. The characteristic polynomial becomes
      $ s^4 + 4s^3 + 8s^2 + 8s + K , $
      which is the characteristic polynomial of a unity-feedback loop with
      $ G(s) = frac(K, s^4 + 4s^3 + 8s^2 + 8s) . $
      Factorise the open-loop denominator, and sketch the root locus as $K$ runs from $0$ to $infinity$. Give the asymptote angles, the centroid, the breakaway point and the gain there.
    ],
    answer: answer-box()[
      - *Factorising the open-loop denominator:*
        $ D(s) = s^4 + 4s^3 + 8s^2 + 8s = s(s^3 + 4s^2 + 8s + 8) $
        Testing $s = -2$ in the cubic: $(-2)^3 + 4(-2)^2 + 8(-2) + 8 = -8 + 16 - 16 + 8 = 0$, so $(s + 2)$ is a factor:
        $ s^3 + 4s^2 + 8s + 8 = (s + 2)(s^2 + 2s + 4) $
        Thus:
        $ D(s) = s(s + 2)(s^2 + 2s + 4) $
        The $n = 4$ open-loop poles are at *$s = 0$*, *$s = -2$*, and *$s = -1 plus.minus j sqrt(3)$* (with $m = 0$ finite zeros).

      - *Real-axis segment:*
        Because the complex conjugate poles $-1 plus.minus j sqrt(3)$ cancel on the real axis, only the real poles at $0$ and $-2$ determine the real-axis locus, giving *$(-2, 0)$*.

      - *Asymptote angles and centroid:*
        With $n - m = 4$:
        $
          theta_q = frac((2q + 1)180 degree, 4) arrow.r.double 45 degree, quad 135 degree, quad 225 degree, quad 315 degree " (or " plus.minus 45 degree, plus.minus 135 degree ")"
        $
        $ sigma_a = frac(0 + (-2) + (-1 + j sqrt(3)) + (-1 - j sqrt(3)), 4) = frac(-4, 4) = -1 $

      - *Breakaway point and gain there:*
        Setting $K(s) = -(s^4 + 4s^3 + 8s^2 + 8s)$ and differentiating:
        $ frac(d K, d s) = -(4s^3 + 12s^2 + 16s + 8) = -4(s^3 + 3s^2 + 4s + 2) = 0 $
        Notice $s = -1$ is a root: $(-1)^3 + 3(-1)^2 + 4(-1) + 2 = -1 + 3 - 4 + 2 = 0$, giving:
        $ s^3 + 3s^2 + 4s + 2 = (s + 1)(s^2 + 2s + 2) = 0 $
        The real root in $(-2, 0)$ is the *breakaway point $s_b = -1$* (the other roots $-1 plus.minus j$ are complex; note also the symmetry about $"Re"(s) = -1$).
        Evaluating $K$ at $s_b = -1$:
        $ K_b = -((-1)^4 + 4(-1)^3 + 8(-1)^2 + 8(-1)) = -(1 - 4 + 8 - 8) = 3 $

      - *Imaginary-axis crossing ($a = 8$):*
        From part (a), $K_"max" = 2(8 - 2) = 12$, where the branches cross the imaginary axis at $s = plus.minus j sqrt(2) approx plus.minus j 1.414$.

      #align(center)[
        #canvas(length: 0.85cm, {
          import draw: *

          // Axes
          line((-4.2, 0), (2.6, 0), stroke: gray + 0.8pt, mark: (end: "stealth", scale: 0.7))
          line((0, -3.6), (0, 3.6), stroke: gray + 0.8pt, mark: (end: "stealth", scale: 0.7))
          content((2.8, 0.35))[$sigma$]
          content((0.55, 3.4))[$j omega$]

          // Ticks
          for x in (-3, -2, -1, 1, 2) {
            line((x, -0.12), (x, 0.12), stroke: gray + 0.7pt)
            content((x, -0.42), text(7.5pt)[$#x$])
          }
          for y in (-2, 2) {
            line((-0.12, y), (0.12, y), stroke: gray + 0.7pt)
            content((-0.5, y), text(7.5pt)[$#y$])
          }

          // Asymptotes from sigma_a = -1 at +-45 deg and +-135 deg
          let sa = -1.0
          for ang in (45deg, 135deg, -135deg, -45deg) {
            line((sa, 0), (sa + 4.3 * calc.cos(ang), 4.3 * calc.sin(ang)), stroke: (
              paint: gray,
              dash: "dashed",
              thickness: 0.8pt,
            ))
          }
          circle((sa, 0), radius: 0.08, fill: white, stroke: gray + 0.8pt)

          // Real-axis locus (-2, 0) meeting at s_b = -1
          line((0, 0), (-1, 0), stroke: (paint: navy, thickness: 2pt))
          line((-2, 0), (-1, 0), stroke: (paint: navy, thickness: 2pt))

          // Symmetric branches from breakaway (-1, 0) splitting right/left toward +-45 deg asymptotes
          bezier(
            (-1, 0),
            (sa + 4.0 * calc.cos(45deg), 4.0 * calc.sin(45deg)),
            (-0.95, 1.05),
            (0.15, 1.55),
            stroke: (paint: navy, thickness: 2pt),
            mark: (end: "stealth", scale: 0.65, fill: navy),
          )
          bezier(
            (-1, 0),
            (sa + 4.0 * calc.cos(-45deg), 4.0 * calc.sin(-45deg)),
            (-0.95, -1.05),
            (0.15, -1.55),
            stroke: (paint: navy, thickness: 2pt),
            mark: (end: "stealth", scale: 0.65, fill: navy),
          )

          // Upper branch from (-1, sqrt(3)): departs at -90 deg (downward), then curves up-left toward the 135 deg asymptote
          let s3 = calc.sqrt(3.0)
          bezier(
            (-1, s3),
            (sa + 4.0 * calc.cos(135deg), 4.0 * calc.sin(135deg)),
            (-1.1, 1.1),
            (-2.5, 1.7),
            stroke: (paint: navy, thickness: 2pt),
            mark: (end: "stealth", scale: 0.65, fill: navy),
          )
          // Lower branch from (-1, -sqrt(3)): departs at +90 deg (upward), then curves down-left toward the -135 deg asymptote
          bezier(
            (-1, -s3),
            (sa + 4.0 * calc.cos(-135deg), 4.0 * calc.sin(-135deg)),
            (-1.1, -1.1),
            (-2.5, -1.7),
            stroke: (paint: navy, thickness: 2pt),
            mark: (end: "stealth", scale: 0.65, fill: navy),
          )

          // Imaginary-axis crossing dots at +-j*sqrt(2)
          let w2 = calc.sqrt(2.0)
          circle((0, w2), radius: 0.08, fill: navy, stroke: navy)
          circle((0, -w2), radius: 0.08, fill: navy, stroke: navy)
          content((1.25, w2 - 0.1), text(7.5pt)[$j sqrt(2), K=12$])

          // Breakaway point marker at (-1, 0)
          circle((-1, 0), radius: 0.08, fill: white, stroke: navy + 1pt)

          // Poles at 0, -2, -1 +- j*sqrt(3)
          for pt in ((0, 0), (-2, 0), (-1, s3), (-1, -s3)) {
            draw-pole(pt)
          }
        })
      ]
      #align(center)[Figure 3: Root locus for $G(s) = K \/ (s(s+2)(s^2 + 2s + 4))$.]
    ],
  )
]
