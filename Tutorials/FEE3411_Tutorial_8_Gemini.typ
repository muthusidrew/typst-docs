#import "@local/assignment-template:0.1.0": *
#import "@preview/cetz:0.5.3": canvas, draw
#show: assignment.with(
  reg-no: "12345678",
  name: "Your Name",
  assignment-name: "Tutorial 8 — The Root Locus",
)
// ============================================================
// Question 1 — three real poles
// ============================================================
#numed-question(lead: [Three real poles])[
  A unity-feedback system has
  $ G(s) = frac(K, s(s+1)(s+6)), quad K > 0 . $
  #sub-question(
    [
      How many branches has the locus, and where does each one start and end?
    ],
    answer: answer-box()[
      The number of branches equals the number of closed-loop poles for any fixed $K > 0$, which is the degree of the closed-loop characteristic polynomial:
      $ s(s+1)(s+6) + K = s^3 + 7s^2 + 6s + K = 0 . $
      This is a cubic, so there are 3 closed-loop poles for every $K > 0$, hence *3 branches*. Equivalently, $n = 3$ open-loop poles and $m = 0$ finite zeros, so the count is $n = 3$ either way.

      The closed-loop poles are the three roots of $s^3 + 7s^2 + 6s + K = 0$; they are *not* fixed, but move continuously as $K$ varies, and the locus is exactly the set of paths they trace. Snapshots:
      - $K = 0$: closed-loop poles coincide with the open-loop poles $s = 0, -1, -6$ — this is where all 3 branches start.
      - $K = K_b approx 1.378$: a double pole at the breakaway $s_b approx -0.477$ and a third pole at $approx -6.046$.
      - $K = 42$: poles at $-7$ and $plus.minus j sqrt(6)$ — the imaginary-axis crossing.
      - $K -> oo$: all 3 poles recede to infinity ($|s| -> oo$) along the asymptotes at $60 degree, 180 degree, 300 degree$ (since $n - m = 3 - 0 = 3$).
    ],
  )
  #sub-question(
    [
      Mark the segments of the real axis that lie on the locus.
    ],
    answer: answer-box()[
      For $K > 0$, a point on the real axis lies on the root locus if and only if the total number of real open-loop poles and zeros strictly to its right is odd:
      - $(0, oo)$: 0 poles/zeros to the right (even) $==>$ not on the locus.
      - $(-1, 0)$: 1 pole ($s = 0$) to the right (odd) $==>$ on the locus.
      - $(-6, -1)$: 2 poles ($s = 0, -1$) to the right (even) $==>$ not on the locus.
      - $(-oo, -6)$: 3 poles ($s = 0, -1, -6$) to the right (odd) $==>$ on the locus.

      So for $K > 0$ the occupied real-axis segments are the open intervals
      $ (-1, 0) quad "and" quad (-oo, -6) . $

      _Endpoint convention._ At $K = 0$ the closed-loop poles coincide with the open-loop poles $s = 0, -1, -6$, so those three points are themselves on the locus (they are the starting points of the branches). Including the $K = 0$ endpoints, the real-axis locus is therefore
      $ (-oo, -6] union [-1, 0] . $
      (The point $-oo$ is never included, since it is not a real number — the branch merely recedes toward it as $K -> oo$ along the $180 degree$ asymptote.)
    ],
  )
  #sub-question(
    [
      Find the asymptote angles and the centroid $sigma_a$.
    ],
    answer: answer-box()[
      With $n = 3$ and $m = 0$, the $n - m = 3$ asymptote angles are:
      $ theta_q = frac((2q + 1)180 degree, n - m) = frac((2q + 1)180 degree, 3), quad q = 0, 1, 2 $
      yielding $60 degree$, $180 degree$, and $300 degree$ (or $-60 degree$).
      The centroid $sigma_a$ is:
      $ sigma_a = frac(sum p_i - sum z_j, n - m) = frac((0 - 1 - 6) - 0, 3 - 0) = -frac(7, 3) approx -2.333 . $
    ],
  )
  #sub-question(
    [
      Find the breakaway point and the gain there. Two roots of $d K \/ d s = 0$ are real: say which one you discard, and why.
    ],
    answer: answer-box()[
      From the characteristic equation $1 + G(s) = 0$, we have $s(s+1)(s+6) + K = 0$, which gives:
      $ K(s) = -(s^3 + 7s^2 + 6s) . $
      Differentiating with respect to $s$ and setting $dif K \/ dif s = 0$:
      $ frac(dif K, dif s) = -(3s^2 + 14s + 6) = 0 quad ==> quad 3s^2 + 14s + 6 = 0 . $
      Applying the quadratic formula:
      $
        s = frac(-14 plus.minus sqrt(14^2 - 4(3)(6)), 2(3)) = frac(-14 plus.minus sqrt(124), 6) = frac(-7 plus.minus sqrt(31), 3) .
      $
      Evaluating both real roots ($sqrt(31) approx 5.5678$):
      - $s_1 = frac(-7 + sqrt(31), 3) approx -0.4774 in (-1, 0)$: this lies on a valid real-axis locus segment for $K > 0$ and is the breakaway point ($s_b approx -0.477$).
      - $s_2 = frac(-7 - sqrt(31), 3) approx -4.1893 in (-6, -1)$: discarded because the interval $(-6, -1)$ is not part of the $K > 0$ root locus (evaluating $K(s_2)$ yields a negative gain $K approx -12.08 < 0$, which belongs to the complementary $0 degree$ locus).
      Substituting $s_b approx -0.4774$ into $K(s) = -s(s+1)(s+6)$:
      $ K_b = -(-0.4774)(0.5226)(5.5226) = frac(62sqrt(31) - 308, 27) approx 1.378 . $
    ],
  )
  #sub-question(
    [
      Find the gain at which the locus crosses the imaginary axis, and the frequency of the oscillation there.
    ],
    answer: answer-box()[
      Substitute $s = j omega$ into the characteristic equation $s^3 + 7s^2 + 6s + K = 0$:
      $ (j omega)^3 + 7(j omega)^2 + 6(j omega) + K = 0 quad ==> quad (K - 7omega^2) + j omega(6 - omega^2) = 0 . $
      Equating the imaginary part to zero (for nonzero oscillation $omega > 0$):
      $ 6 - omega^2 = 0 quad ==> quad omega = sqrt(6) approx 2.449 "rad/s" . $
      Equating the real part to zero gives the critical gain:
      $ K_"crit" = 7omega^2 = 7(6) = 42 . $
    ],
  )
  #sub-question(
    [
      State the range of $K$ for stability.
    ],
    answer: answer-box()[
      Constructing the Routh array for $s^3 + 7s^2 + 6s + K = 0$:
      $ mat(s^3, 1, 6; s^2, 7, K; s^1, frac(42 - K, 7), 0; s^0, K, 0;) $
      All entries in the first column are strictly positive if and only if $K > 0$ and $(42 - K)/7 > 0$, giving:
      $ 0 < K < 42 . $
    ],
  )
  #sub-question(
    [
      Sketch the locus.
    ],
    answer: answer-box()[
      #align(center)[
        #canvas(length: 0.78cm, {
          import draw: *
          // Axes
          line((-7.6, 0), (1.8, 0), stroke: gray + 0.8pt, mark: (end: "stealth", scale: 0.7))
          line((0, -4.4), (0, 4.4), stroke: gray + 0.8pt, mark: (end: "stealth", scale: 0.7))
          content((2.0, 0.35))[$sigma$]
          content((0.55, 4.2))[$j omega$]
          // Ticks
          for x in (-6, -4, -2, 1) {
            line((x, -0.12), (x, 0.12), stroke: gray + 0.7pt)
            content((x, -0.45), text(8pt)[$#x$])
          }
          for y in (-4, -2, 2, 4) {
            line((-0.12, y), (0.12, y), stroke: gray + 0.7pt)
            content((-0.55, y), text(8pt)[$#y$])
          }
          // Asymptotes from sigma_a = -7/3 at 60 deg, -60 deg, 180 deg
          let sa = -7.0 / 3.0
          line((sa, 0), (sa + 4.3 * calc.cos(60deg), 4.3 * calc.sin(60deg)), stroke: (
            paint: gray,
            dash: "dashed",
            thickness: 0.8pt,
          ))
          line((sa, 0), (sa + 4.3 * calc.cos(-60deg), 4.3 * calc.sin(-60deg)), stroke: (
            paint: gray,
            dash: "dashed",
            thickness: 0.8pt,
          ))
          line((sa, 0), (-7.5, 0), stroke: (paint: gray, dash: "dashed", thickness: 0.8pt))
          circle((sa, 0), radius: 0.08, fill: white, stroke: gray + 0.8pt)
          content((sa - 0.1, -0.5), text(7.5pt, fill: gray)[$sigma_a$])
          // Real-axis locus segments: (-1, 0) and (-7.5, -6)
          let sb = (-7.0 + calc.sqrt(31.0)) / 3.0
          line((0, 0), (sb, 0), stroke: (paint: navy, thickness: 2pt))
          line((-1, 0), (sb, 0), stroke: (paint: navy, thickness: 2pt))
          line(
            (-6, 0),
            (-7.5, 0),
            stroke: (paint: navy, thickness: 2pt),
            mark: (end: "stealth", scale: 0.65, fill: navy),
          )
          // Complex branches from breakaway s_b = -0.4774 through j*sqrt(6)
          let wcrit = calc.sqrt(6.0)
          bezier(
            (sb, 0),
            (sa + 3.9 * calc.cos(60deg), 3.9 * calc.sin(60deg)),
            (-0.45, 1.3),
            (0.45, 2.35),
            stroke: (paint: navy, thickness: 2pt),
            mark: (end: "stealth", scale: 0.65, fill: navy),
          )
          bezier(
            (sb, 0),
            (sa + 3.9 * calc.cos(-60deg), 3.9 * calc.sin(-60deg)),
            (-0.45, -1.3),
            (0.45, -2.35),
            stroke: (paint: navy, thickness: 2pt),
            mark: (end: "stealth", scale: 0.65, fill: navy),
          )
          // Crossing markers & breakaway point
          circle((0, wcrit), radius: 0.09, fill: navy, stroke: navy)
          circle((0, -wcrit), radius: 0.09, fill: navy, stroke: navy)
          content((1.4, wcrit + 0.1), text(7.5pt)[$j sqrt(6)$, $K=42$])
          circle((sb, 0), radius: 0.08, fill: white, stroke: navy + 1pt)
          // Open-loop poles (x) at 0, -1, -6
          for p in (0, -1, -6) {
            line((p - 0.14, -0.14), (p + 0.14, 0.14), stroke: red + 1.4pt)
            line((p - 0.14, 0.14), (p + 0.14, -0.14), stroke: red + 1.4pt)
          }
        })
      ]
    ],
  )
]
// ============================================================
// Question 2 — the same shape, with a zero added
// ============================================================
#numed-question(lead: [The same shape, with a zero added])[
  $ G(s)H(s) = frac(K(s+2), s(s+6)(s+8)), quad K > 0 . $
  #sub-question(
    [
      How many branches go to infinity now, and at what angles?
    ],
    answer: answer-box()[
      Here $n = 3$ poles at $0, -6, -8$ and $m = 1$ finite zero at $-2$. One branch terminates at the finite zero at $s = -2$, so $n - m = 2$ branches go to infinity.
      Their asymptote angles are:
      $
        theta_q = frac((2q + 1)180 degree, 2), quad q = 0, 1 quad ==> quad 90 degree " and " 270 degree " (or " -90 degree ")" .
      $
    ],
  )
  #sub-question(
    [
      Find $sigma_a$ and the real-axis segments.
    ],
    answer: answer-box()[
      The centroid of the two asymptotes is:
      $ sigma_a = frac((0 - 6 - 8) - (-2), 3 - 1) = frac(-12, 2) = -6 . $
      Checking the real axis for an odd number of real poles and zeros to the right ($K > 0$):
      - $(-2, 0)$: 1 pole ($s = 0$) to the right $==>$ on the locus (the pole at 0 travels straight left to the zero at $-2$).
      - $(-6, -2)$: 2 singularities ($0, -2$) to the right $==>$ not on the locus.
      - $(-8, -6)$: 3 singularities ($0, -2, -6$) to the right $==>$ on the locus (poles at $-6$ and $-8$ meet and break away).
      - $(-oo, -8)$: 4 singularities to the right $==>$ not on the locus.
      Thus, the real-axis segments are $(-2, 0)$ and $(-8, -6)$.
    ],
  )
  #sub-question(
    [
      Find the breakaway point and the gain there.
    ],
    answer: answer-box()[
      Setting $dif K \/ dif s = 0$ from $K(s) = -frac(s(s+6)(s+8), s+2)$ gives:
      $
        frac(1, s) + frac(1, s+6) + frac(1, s+8) = frac(1, s+2) quad ==> quad frac(3s^2 + 28s + 48, s^3 + 14s^2 + 48s) = frac(1, s+2) .
      $
      Cross-multiplying simplifies to the cubic:
      $ s^3 + 10s^2 + 28s + 48 = 0 . $
      The unique real root in the valid interval $(-8, -6)$ is $s_b approx -6.971$. Evaluating $K(s)$ at $s_b = -6.9708$:
      $ K_b = -frac((-6.9708)(-0.9708)(1.0292), -4.9708) approx 1.401 . $
    ],
  )
  #sub-question(
    [
      Show that this loop is stable for every positive $K$.
    ],
    answer: answer-box()[
      The closed-loop characteristic polynomial is:
      $ s(s+6)(s+8) + K(s+2) = s^3 + 14s^2 + (48 + K)s + 2K = 0 . $
      Forming the Routh array:
      $ mat(s^3, 1, 48 + K; s^2, 14, 2K; s^1, frac(14(48 + K) - 2K, 14) = frac(672 + 12K, 14), 0; s^0, 2K, 0;) $
      For every $K > 0$, all four entries in the first column ($1$, $14$, $48 + frac(6, 7)K$, and $2K$) are strictly positive. By the Routh–Hurwitz stability criterion, all closed-loop poles remain strictly in the open left-half plane for every $K > 0$.
    ],
  )
  #sub-question(
    [
      Sketch the locus, and say in one sentence what the zero has done.
    ],
    answer: answer-box()[
      #align(center)[
        #canvas(length: 0.78cm, {
          import draw: *
          // Axes
          line((-9.2, 0), (1.4, 0), stroke: gray + 0.8pt, mark: (end: "stealth", scale: 0.7))
          line((0, -4.0), (0, 4.0), stroke: gray + 0.8pt, mark: (end: "stealth", scale: 0.7))
          content((1.6, 0.35))[$sigma$]
          content((0.55, 3.8))[$j omega$]
          // Ticks
          for x in (-8, -6, -4, -2) {
            line((x, -0.12), (x, 0.12), stroke: gray + 0.7pt)
            content((x, -0.45), text(8pt)[$#x$])
          }
          for y in (-3, -1.5, 1.5, 3) {
            line((-0.12, y), (0.12, y), stroke: gray + 0.7pt)
            content((-0.55, y), text(8pt)[$#y$])
          }
          // Vertical asymptotes at sigma_a = -6
          let sa = -6.0
          line((sa, -3.7), (sa, 3.7), stroke: (paint: gray, dash: "dashed", thickness: 0.8pt))
          circle((sa, 0), radius: 0.08, fill: white, stroke: gray + 0.8pt)
          content((sa - 0.65, -0.45), text(7.5pt, fill: gray)[$sigma_a = -6$])
          // Locus on (-2, 0) -> zero at -2
          line((0, 0), (-2, 0), stroke: (paint: navy, thickness: 2pt), mark: (end: "stealth", scale: 0.65, fill: navy))
          // Locus on (-8, -6) meeting at s_b ~ -6.971
          let sb = -6.971
          line((-6, 0), (sb, 0), stroke: (paint: navy, thickness: 2pt))
          line((-8, 0), (sb, 0), stroke: (paint: navy, thickness: 2pt))
          circle((sb, 0), radius: 0.08, fill: white, stroke: navy + 1pt)
          // Branches breaking away toward vertical asymptotes sigma = -6
          bezier(
            (sb, 0),
            (-6, 3.6),
            (-7.0, 1.3),
            (-6.15, 2.5),
            stroke: (paint: navy, thickness: 2pt),
            mark: (end: "stealth", scale: 0.65, fill: navy),
          )
          bezier(
            (sb, 0),
            (-6, -3.6),
            (-7.0, -1.3),
            (-6.15, -2.5),
            stroke: (paint: navy, thickness: 2pt),
            mark: (end: "stealth", scale: 0.65, fill: navy),
          )
          // Poles (x) at 0, -6, -8
          for p in (0, -6, -8) {
            line((p - 0.14, -0.14), (p + 0.14, 0.14), stroke: red + 1.4pt)
            line((p - 0.14, 0.14), (p + 0.14, -0.14), stroke: red + 1.4pt)
          }
          // Zero (o) at -2
          circle((-2, 0), radius: 0.13, fill: white, stroke: navy + 1.4pt)
        })
      ]
      #v(0.2cm)
      Effect of the zero: Adding the left-half-plane zero at $s = -2$ captures one branch in the left-half plane and pulls the remaining two asymptotes vertically onto $sigma_a = -6$, eliminating the $j omega$-axis crossing so the system stays stable for all $K > 0$.
    ],
  )
]
// ============================================================
// Question 3 — a pair of complex poles
// ============================================================
#numed-question(lead: [A pair of complex poles])[
  $ G(s) = frac(K, s(s^2 + 2s + 5)), quad H(s) = 1 . $
  #sub-question(
    [
      Locate the open-loop poles.
    ],
    answer: answer-box()[
      Setting the denominator $s(s^2 + 2s + 5) = 0$ gives three open-loop poles:
      $ s_1 = 0, quad s_(2,3) = frac(-2 plus.minus sqrt(4 - 20), 2) = -1 plus.minus j 2 . $
    ],
  )
  #sub-question(
    [
      Which parts of the real axis are on the locus?
    ],
    answer: answer-box()[
      Complex conjugate poles contribute equal and opposite angles to any point on the real axis, so only the single real pole at $s = 0$ determines the real-axis segments: the locus lies on $(-oo, 0)$.
    ],
  )
  #sub-question(
    [
      Find the asymptote angles and $sigma_a$.
    ],
    answer: answer-box()[
      With $n = 3$ poles and $m = 0$ zeros ($n - m = 3$):
      $
        theta_q = frac((2q + 1)180 degree, 3), quad q = 0, 1, 2 quad ==> quad 60 degree, 180 degree, 300 degree " (or " -60 degree ")" .
      $
      The centroid is:
      $ sigma_a = frac(0 + (-1 + j 2) + (-1 - j 2), 3) = -frac(2, 3) approx -0.667 . $
    ],
  )
  #sub-question(
    [
      Compute the angle of departure from the pole in the upper half plane. Measure it with your protractor before you compute it, and see how far out you were.
    ],
    answer: answer-box()[
      - *Protractor measurement:* Centering a protractor at $p_2 = -1 + j 2$ with $0 degree$ horizontal to the right, a freehand sketch curving gently toward the $60 degree$ asymptote leaves $p_2$ slightly downward-right at roughly $-26 degree$ (within $1 degree$ of the exact angle).
      - *Exact computation:* Applying the angle condition $sum theta_z - sum theta_p = 180 degree$ at a test point infinitesimally close to $p_2 = -1 + j 2$:
        - Angle from $p_1 = 0$ to $p_2$: $theta_(p_1) = 180 degree - arctan(2 \/ 1) = 180 degree - 63.435 degree = 116.565 degree$.
        - Angle from $p_3 = -1 - j 2$ to $p_2$: $theta_(p_3) = 90 degree$ (straight up).
        - Solving for the angle of departure $theta_"dep"$:
      $
        0 degree - (theta_"dep" + 116.565 degree + 90 degree) = 180 degree quad ==> quad theta_"dep" = -26.565 degree approx -26.6 degree .
      $
    ],
  )
  #sub-question(
    [
      Find the gain and frequency at the imaginary-axis crossing.
    ],
    answer: answer-box()[
      Substitute $s = j omega$ into the characteristic equation $s^3 + 2s^2 + 5s + K = 0$:
      $ -j omega^3 - 2omega^2 + j 5omega + K = 0 quad ==> quad (K - 2omega^2) + j omega(5 - omega^2) = 0 . $
      Setting the imaginary part to zero ($omega > 0$) gives the oscillation frequency:
      $ omega = sqrt(5) approx 2.236 "rad/s" . $
      Setting the real part to zero gives the gain at the crossing:
      $ K_"crit" = 2omega^2 = 2(5) = 10 . $
    ],
  )
  #sub-question(
    [
      Sketch the locus.
    ],
    answer: answer-box()[
      #align(center)[
        #canvas(length: 0.85cm, {
          import draw: *
          // Axes
          line((-5.2, 0), (1.8, 0), stroke: gray + 0.8pt, mark: (end: "stealth", scale: 0.7))
          line((0, -3.6), (0, 3.6), stroke: gray + 0.8pt, mark: (end: "stealth", scale: 0.7))
          content((2.0, 0.35))[$sigma$]
          content((0.55, 3.4))[$j omega$]
          // Ticks
          for x in (-4, -2, -1, 1) {
            line((x, -0.12), (x, 0.12), stroke: gray + 0.7pt)
            content((x, -0.42), text(7.5pt)[$#x$])
          }
          for y in (-2, 2) {
            line((-0.12, y), (0.12, y), stroke: gray + 0.7pt)
            content((-0.5, y), text(7.5pt)[$#y$])
          }
          // Asymptotes from sigma_a = -2/3 = -0.667
          let sa = -2.0 / 3.0
          line((sa, 0), (sa + 3.6 * calc.cos(60deg), 3.6 * calc.sin(60deg)), stroke: (
            paint: gray,
            dash: "dashed",
            thickness: 0.8pt,
          ))
          line((sa, 0), (sa + 3.6 * calc.cos(-60deg), 3.6 * calc.sin(-60deg)), stroke: (
            paint: gray,
            dash: "dashed",
            thickness: 0.8pt,
          ))
          line((sa, 0), (-5.0, 0), stroke: (paint: gray, dash: "dashed", thickness: 0.8pt))
          circle((sa, 0), radius: 0.08, fill: white, stroke: gray + 0.8pt)
          // Real-axis locus (-5.0, 0)
          line(
            (0, 0),
            (-5.0, 0),
            stroke: (paint: navy, thickness: 2pt),
            mark: (end: "stealth", scale: 0.65, fill: navy),
          )
          // Complex locus branches from (-1, +-2) crossing jsqrt(5) = j2.236
          let w5 = calc.sqrt(5.0)
          bezier(
            (-1, 2),
            (sa + 3.2 * calc.cos(60deg), 3.2 * calc.sin(60deg)),
            (-0.45, 1.72),
            (0.25, 2.55),
            stroke: (paint: navy, thickness: 2pt),
            mark: (end: "stealth", scale: 0.65, fill: navy),
          )
          bezier(
            (-1, -2),
            (sa + 3.2 * calc.cos(-60deg), 3.2 * calc.sin(-60deg)),
            (-0.45, -1.72),
            (0.25, -2.55),
            stroke: (paint: navy, thickness: 2pt),
            mark: (end: "stealth", scale: 0.65, fill: navy),
          )
          // Imaginary-axis crossing markers
          circle((0, w5), radius: 0.09, fill: navy, stroke: navy)
          circle((0, -w5), radius: 0.09, fill: navy, stroke: navy)
          content((1.35, w5 + 0.15), text(7.5pt)[$j sqrt(5)$, $K=10$])
          // Poles (x) at 0, -1+2j, -1-2j
          for pt in ((0, 0), (-1, 2), (-1, -2)) {
            line((pt.at(0) - 0.14, pt.at(1) - 0.14), (pt.at(0) + 0.14, pt.at(1) + 0.14), stroke: red + 1.4pt)
            line((pt.at(0) - 0.14, pt.at(1) + 0.14), (pt.at(0) + 0.14, pt.at(1) - 0.14), stroke: red + 1.4pt)
          }
        })
      ]
    ],
  )
]
// ============================================================
// Question 4 — a right-half-plane zero
// ============================================================
#numed-question(lead: [A right-half-plane zero])[
  A non-minimum-phase plant in a unity-feedback loop:
  $ G(s) = frac(K(s-2), (s+1)(s+6)), quad K > 0 . $
  #sub-question(
    [
      Find the real-axis segments.
    ],
    answer: answer-box()[
      Open-loop poles are at $s = -1, -6$ and the open-loop zero is at $s = +2$. Counting real singularities strictly to the right ($K > 0$):
      - $(2, oo)$: 0 singularities $==>$ not on locus.
      - $(-1, 2)$: 1 zero ($+2$) $==>$ on the locus (pole at $-1$ moves right toward zero at $+2$).
      - $(-6, -1)$: 2 singularities ($+2, -1$) $==>$ not on locus.
      - $(-oo, -6)$: 3 singularities ($+2, -1, -6$) $==>$ on the locus (pole at $-6$ moves left toward $-oo$).
      The real-axis segments are $(-1, 2)$ and $(-oo, -6)$.
    ],
  )
  #sub-question(
    [
      How many branches go to infinity, and at what angle?
    ],
    answer: answer-box()[
      With $n = 2$ poles and $m = 1$ zero, $n - m = 1$ branch goes to infinity at angle:
      $ theta_0 = frac((2(0) + 1)180 degree, 1) = 180 degree . $
    ],
  )
  #sub-question(
    [
      Sketch the locus.
    ],
    answer: answer-box()[
      #align(center)[
        #canvas(length: 0.78cm, {
          import draw: *
          // Axes
          line((-8.2, 0), (3.2, 0), stroke: gray + 0.8pt, mark: (end: "stealth", scale: 0.7))
          line((0, -2.2), (0, 2.2), stroke: gray + 0.8pt, mark: (end: "stealth", scale: 0.7))
          content((3.4, 0.35))[$sigma$]
          content((0.55, 2.0))[$j omega$]
          // Ticks
          for x in (-6, -4, -2, -1, 2) {
            line((x, -0.12), (x, 0.12), stroke: gray + 0.7pt)
            content((x, -0.45), text(7.5pt)[$#x$])
          }
          // Locus on (-1, 2) -> zero at +2
          line((-1, 0), (2, 0), stroke: (paint: navy, thickness: 2pt), mark: (end: "stealth", scale: 0.65, fill: navy))
          // Locus on (-8.0, -6) -> -infinity
          line(
            (-6, 0),
            (-8.0, 0),
            stroke: (paint: navy, thickness: 2pt),
            mark: (end: "stealth", scale: 0.65, fill: navy),
          )
          // Crossing marker at origin (K = 3)
          circle((0, 0), radius: 0.09, fill: navy, stroke: navy)
          content((0.75, 0.45), text(7.5pt)[$s=0$, $K=3$])
          // Poles (x) at -1 and -6
          for p in (-1, -6) {
            line((p - 0.14, -0.14), (p + 0.14, 0.14), stroke: red + 1.4pt)
            line((p - 0.14, 0.14), (p + 0.14, -0.14), stroke: red + 1.4pt)
          }
          // Zero (o) at +2
          circle((2, 0), radius: 0.13, fill: white, stroke: navy + 1.4pt)
        })
      ]
    ],
  )
  #sub-question(
    [
      For what range of $K$ is the loop stable?
    ],
    answer: answer-box()[
      The characteristic equation is:
      $ (s+1)(s+6) + K(s-2) = s^2 + (7 + K)s + (6 - 2K) = 0 . $
      For a second-order system with $K > 0$, both poles lie strictly in the left-half plane if and only if all coefficients are positive:
      $ 7 + K > 0 " and " 6 - 2K > 0 quad ==> quad 0 < K < 3 . $
    ],
  )
  #sub-question(
    [
      Where does the locus cross the imaginary axis, and what is unusual about the crossing?
    ],
    answer: answer-box()[
      At $K = 3$, the characteristic equation becomes $s^2 + 10s = s(s + 10) = 0$, so the locus crosses the imaginary axis at the origin $s = 0$ ($omega = 0$ rad/s).
      What is unusual is that instead of a complex-conjugate pair crossing at a nonzero frequency $plus.minus j omega$ ($omega > 0$), a single real closed-loop pole slides monotonically along the real axis through $s = 0$ into the right-half plane (causing monotonic exponential divergence rather than growing oscillation for $K > 3$).
    ],
  )
  #sub-question(
    [
      One quantity in the standard list of rules is not worth computing for this system. Which, and why?
    ],
    answer: answer-box()[
      The asymptote centroid $sigma_a$ is not worth computing because $n - m = 1$, meaning there is only a single asymptote along the negative real axis at $180 degree$ (a centroid is only needed to locate the intersection point of two or more diverging asymptotes).
    ],
  )
]
// ============================================================
// Question 5 — skeletons only
// ============================================================
#numed-question(lead: [Skeletons only])[
  For each configuration below, give only the skeleton: the number of branches, the real-axis segments, the number of asymptotes with their angles, and $sigma_a$.
  #sub-question(
    [
      $ G(s) = frac(K, (s+1)(s+3)(s+5)) $
    ],
    answer: answer-box()[
      - Branches: 3 (poles at $-1, -3, -5$).
      - Real-axis segments ($K > 0$): $(-3, -1)$ and $(-oo, -5)$.
      - Asymptotes ($n - m = 3$): 3 asymptotes at $60 degree$, $180 degree$, and $300 degree$ (or $-60 degree$).
      - Centroid: $sigma_a = frac(-1 - 3 - 5, 3) = -3$.
    ],
  )
  #sub-question(
    [
      $ G(s) = frac(K, s(s+2)(s+5)(s+9)) $
    ],
    answer: answer-box()[
      - Branches: 4 (poles at $0, -2, -5, -9$).
      - Real-axis segments ($K > 0$): $(-2, 0)$ and $(-9, -5)$.
      - Asymptotes ($n - m = 4$): 4 asymptotes at $45 degree$, $135 degree$, $225 degree$, and $315 degree$ (or $plus.minus 45 degree$, $plus.minus 135 degree$).
      - Centroid: $sigma_a = frac(0 - 2 - 5 - 9, 4) = -4$.
    ],
  )
  #sub-question(
    [
      $ G(s) = frac(K(s+1), s(s+3)(s+7)) $
    ],
    answer: answer-box()[
      - Branches: 3 (poles at $0, -3, -7$; zero at $-1$).
      - Real-axis segments ($K > 0$): $(-1, 0)$ and $(-7, -3)$.
      - Asymptotes ($n - m = 2$): 2 asymptotes at $90 degree$ and $270 degree$ (or $-90 degree$).
      - Centroid: $sigma_a = frac((0 - 3 - 7) - (-1), 2) = -4.5$.
    ],
  )
  #sub-question(
    [
      $ G(s) = frac(K(s+2), s^2 + 4s + 8) $ — and for this one, also the angle of departure from the complex pole in the upper half plane. The answer is worth seeing.
    ],
    answer: answer-box()[
      - *Branches:* 2 (complex poles at $-2 plus.minus j 2$; zero at $-2$).
      - *Real-axis segments ($K > 0$):* $(-oo, -2)$ (one real zero at $-2$ is to the right of any point $sigma < -2$, and the complex pair contributes $0 degree$ net angle).
      - *Asymptotes ($n - m = 1$):* 1 asymptote at $180 degree$.
      - *Centroid:* $sigma_a = frac((-2 + j 2) + (-2 - j 2) - (-2), 1) = -2$.
      - *Angle of departure from $p_1 = -2 + j 2$:*
        Both the zero at $-2$ and the conjugate pole at $-2 - j 2$ lie directly below $p_1$ on the vertical line $sigma = -2$, so $theta_z = +90 degree$ and $theta_(p_2) = +90 degree$. By the angle condition:

      $
        90 degree - (theta_"dep" + 90 degree) = 180 degree quad ==> quad theta_"dep" = -180 degree " (or " +180 degree ")" .
      $
      The branch departs horizontally to the left ($180 degree$), traces a semicircle of radius 2 centred at $(-2, 0)$ to break in at $s = -4$, and then splits along the negative real axis toward $-2$ and $-oo$.
      #v(0.2cm)
      #align(center)[
        #canvas(length: 0.8cm, {
          import draw: *
          // Axes
          line((-5.2, 0), (1.2, 0), stroke: gray + 0.8pt, mark: (end: "stealth", scale: 0.7))
          line((0, -3.0), (0, 3.0), stroke: gray + 0.8pt, mark: (end: "stealth", scale: 0.7))
          content((1.4, 0.35))[$sigma$]
          content((0.55, 2.8))[$j omega$]
          // Ticks
          for x in (-4, -2) {
            line((x, -0.12), (x, 0.12), stroke: gray + 0.7pt)
            content((x, -0.42), text(7.5pt)[$#x$])
          }
          for y in (-2, 2) {
            line((-0.12, y), (0.12, y), stroke: gray + 0.7pt)
            content((-0.5, y), text(7.5pt)[$#y$])
          }
          // Real-axis locus (-5.0, -2)
          line((-4, 0), (-2, 0), stroke: (paint: navy, thickness: 2pt), mark: (end: "stealth", scale: 0.65, fill: navy))
          line(
            (-4, 0),
            (-5.0, 0),
            stroke: (paint: navy, thickness: 2pt),
            mark: (end: "stealth", scale: 0.65, fill: navy),
          )
          // Semicircular branches of radius 2 centred at (-2, 0) from (-2, +-2) to (-4, 0)
          arc((-2, 0), start: 90deg, stop: 180deg, radius: 2.0, stroke: (paint: navy, thickness: 2pt))
          arc((-2, 0), start: 180deg, stop: 270deg, radius: 2.0, stroke: (paint: navy, thickness: 2pt))
          circle((-4, 0), radius: 0.08, fill: white, stroke: navy + 1pt)
          // Poles (x) at -2 +- 2j
          for pt in ((-2, 2), (-2, -2)) {
            line((pt.at(0) - 0.14, pt.at(1) - 0.14), (pt.at(0) + 0.14, pt.at(1) + 0.14), stroke: red + 1.4pt)
            line((pt.at(0) - 0.14, pt.at(1) + 0.14), (pt.at(0) + 0.14, pt.at(1) - 0.14), stroke: red + 1.4pt)
          }
          // Zero (o) at -2
          circle((-2, 0), radius: 0.13, fill: white, stroke: navy + 1.4pt)
        })
      ]
    ],
  )
]
// ============================================================
// Question 6 — the zero that does not help
// ============================================================
#numed-question(lead: [The zero that does not help])[
  Question 2 showed a left-half-plane zero removing a system's gain ceiling. That is the usual behaviour, and it is not a law. Consider
  $ G(s) = frac(K(s+8), s(s+2)(s+4)), quad K > 0 , $
  in which the added zero is also in the left half plane, and much further from the origin.
  #sub-question(
    [
      Find $n - m$, the asymptote angles and $sigma_a$. Comment on where $sigma_a$ has landed.
    ],
    answer: answer-box()[
      Here $n = 3$ poles at $0, -2, -4$ and $m = 1$ zero at $-8$, so $n - m = 2$.
      - Asymptote angles: $90 degree$ and $270 degree$ (or $-90 degree$).
      - Centroid:
      $ sigma_a = frac((0 - 2 - 4) - (-8), 3 - 1) = frac(-6 + 8, 2) = +1 . $
      - Comment: Even though the zero at $s = -8$ is in the left-half plane, subtracting a large negative zero ($-(-8) = +8$) pushes the centroid $sigma_a = +1$ into the unstable right-half plane, placing both vertical asymptotes in the right-half plane.
    ],
  )
  #sub-question(
    [
      Find the range of $K$ for stability and the crossing frequency.
    ],
    answer: answer-box()[
      Characteristic equation:
      $ s(s+2)(s+4) + K(s+8) = s^3 + 6s^2 + (8 + K)s + 8K = 0 . $
      Routh array:
      $
        mat(
          s^3, 1, 8 + K;
          s^2, 6, 8K;
          s^1, frac(6(8 + K) - 8K, 6) = frac(48 - 2K, 6), 0;
          s^0, 8K, 0;
        )
      $
      For stability with $K > 0$, we need $48 - 2K > 0 ==> K < 24$, so the stability range is $0 < K < 24$.
      At $K = 24$, substituting $s = j omega$ into $s^3 + 6s^2 + 32s + 192 = 0$:
      $ (192 - 6omega^2) + j omega(32 - omega^2) = 0 quad ==> quad omega = sqrt(32) = 4sqrt(2) approx 5.657 "rad/s" . $
      #v(0.2cm)
      #align(center)[
        #canvas(length: 0.72cm, {
          import draw: *
          // Axes
          line((-8.8, 0), (2.4, 0), stroke: gray + 0.8pt, mark: (end: "stealth", scale: 0.7))
          line((0, -3.6), (0, 3.6), stroke: gray + 0.8pt, mark: (end: "stealth", scale: 0.7))
          content((2.6, 0.35))[$sigma$]
          content((0.55, 3.4))[$j omega$]
          // Ticks
          for x in (-8, -4, -2, 1) {
            line((x, -0.12), (x, 0.12), stroke: gray + 0.7pt)
            content((x, -0.45), text(7.5pt)[$#x$])
          }
          // Asymptotes at sigma_a = +1 (in RHP)
          let sa = 1.0
          line((sa, -3.3), (sa, 3.3), stroke: (paint: gray, dash: "dashed", thickness: 0.8pt))
          circle((sa, 0), radius: 0.08, fill: white, stroke: gray + 0.8pt)
          content((sa + 0.9, -0.45), text(7.5pt, fill: gray)[$sigma_a = +1$])
          // Real-axis locus on (-2, 0) and (-8, -4)
          line((0, 0), (-2, 0), stroke: (paint: navy, thickness: 2pt))
          line((-4, 0), (-8, 0), stroke: (paint: navy, thickness: 2pt), mark: (end: "stealth", scale: 0.65, fill: navy))
          // Breakaway between -2 and 0 curving into RHP across j4sqrt(2)
          bezier(
            (-1.08, 0),
            (sa, 3.3),
            (-0.8, 1.3),
            (0.5, 2.3),
            stroke: (paint: navy, thickness: 2pt),
            mark: (end: "stealth", scale: 0.65, fill: navy),
          )
          bezier(
            (-1.08, 0),
            (sa, -3.3),
            (-0.8, -1.3),
            (0.5, -2.3),
            stroke: (paint: navy, thickness: 2pt),
            mark: (end: "stealth", scale: 0.65, fill: navy),
          )
          // Poles (x) at 0, -2, -4
          for p in (0, -2, -4) {
            line((p - 0.14, -0.14), (p + 0.14, 0.14), stroke: red + 1.4pt)
            line((p - 0.14, 0.14), (p + 0.14, -0.14), stroke: red + 1.4pt)
          }
          // Zero (o) at -8
          circle((-8, 0), radius: 0.13, fill: white, stroke: navy + 1.4pt)
        })
      ]
    ],
  )
  #sub-question(
    [
      Explain in two sentences why this zero hurts where Question 2's helped.
    ],
    answer: answer-box()[
      In Question 2, the zero at $s = -2$ lies between the dominant poles, shifting the centroid left to $sigma_a = -6$ and capturing a branch in the left-half plane so the locus stays stable for all $K > 0$. Here, placing the zero far to the left at $s = -8$ (further left than the sum of the poles) pushes the centroid to $sigma_a = +1$ in the right-half plane, bending the complex branches across the imaginary axis at $K = 24$.
    ],
  )
  #sub-question(
    [
      A separate, shorter part. For
      $ G(s)H(s) = frac(K, (s+2)(s+10)) , $
      use the angle condition to decide whether each of $s = -6 + j omega_3$ and $s = -5 + j omega_3$ lies on the locus, and find the gain at whichever one does.
    ],
    answer: answer-box()[
      For $K > 0$, a point $s$ lies on the root locus if and only if:
      $ angle G(s)H(s) = -(angle(s+2) + angle(s+10)) = (2q + 1)180 degree . $
      Assuming $omega_3 > 0$:
      - Test $s_1 = -6 + j omega_3$:
      $
        angle(s_1 + 2) + angle(s_1 + 10) = angle(-4 + j omega_3) + angle(4 + j omega_3) = (180 degree - arctan(omega_3 / 4)) + arctan(omega_3 / 4) = 180 degree .
      $
      The angle condition is satisfied, so $s = -6 + j omega_3$ lies on the locus (the vertical perpendicular bisector $sigma = -6$ between the poles at $-2$ and $-10$).
      By the magnitude condition $|G(s_1)H(s_1)| = 1$:
      $
        K = |(s_1 + 2)(s_1 + 10)| = |-4 + j omega_3| dot |4 + j omega_3| = sqrt(16 + omega_3^2) dot sqrt(16 + omega_3^2) = 16 + omega_3^2 .
      $
      - Test $s_2 = -5 + j omega_3$:
      $
        angle(s_2 + 2) + angle(s_2 + 10) = angle(-3 + j omega_3) + angle(5 + j omega_3) = (180 degree - arctan(omega_3 / 3)) + arctan(omega_3 / 5) .
      $
      Since $omega_3 > 0$, $arctan(omega_3 / 3) > arctan(omega_3 / 5)$, so the angle sum is strictly between $0 degree$ and $180 degree$ and never equals an odd multiple of $180 degree$. Thus, $s = -5 + j omega_3$ does not lie on the locus.
    ],
  )
]
