#import "@local/assignment-template:0.1.0": *
#import "@local/calc-helpers:0.4.0": *
#import "@preview/cetz:0.5.3": canvas, draw

#let info = toml("personal-info.toml")
#show: assignment.with(
  reg-no: info.reg_no,
  assignment-name: "FEE 3431: Electrical Power Systems 1A C.A.T",
)

// ============================================================
// Question 1
// ============================================================
#numed-question(lead: [Per-Unit System & Reactance Diagram])[
  #sub-question(
    [
      Define the term 'per unit' and state four advantages of per unit computations in Power Systems.
    ],
    answer: answer-box()[
      *Definition:*
      The *per-unit (p.u.) value* of any electrical quantity (voltage, current, impedance, admittance, or power) is defined as the dimensionless ratio of its actual physical value in SI/engineering units to a chosen reference or *base value* of the same dimension:
      $ "Quantity"_"p.u." = frac("Actual Quantity", "Base Value of Quantity") $

      *Four Advantages of Per-Unit Computations in Power Systems:*
      1. *Elimination of Transformer Turns-Ratio Conversions:* Ideal transformers disappear from the single-phase equivalent circuit when voltage bases on either side are chosen in the ratio of the transformer's nominal turns ratio, avoiding repeated impedance referrals across multiple voltage levels.
      2. *Uniform Parameter Ranges Across Ratings:* The per-unit impedances of generators, transformers, and transmission lines of the same class fall within narrow, predictable numerical ranges regardless of their physical MVA or kV ratings, making data errors easy to spot.
      3. *Elimination of $sqrt(3)$ and $3$ Factors in Three-Phase Systems:* Standard three-phase equations ($S_"p.u." = V_"p.u." I_"p.u."^*$, $V_"p.u." = Z_"p.u." I_"p.u."$) take the exact same form as single-phase equations without requiring $sqrt(3)$ factors between line-to-line and line-to-neutral quantities.
      4. *Simplified Connection Modeling:* Winding configurations (Star/Wye vs. Delta) do not alter the per-unit series impedance of a three-phase transformer bank once line-to-line voltage bases and three-phase MVA bases are properly selected.
    ],
  )

  #sub-question(
    [
      A 300 MVA, 20 kV, 3-phase generator has a sub-transient reactance of 20%. The generator supplies two synchronous motors through a 64 km transmission line having transformers at both ends as shown in Figure Q1. Transformer $T_1$ is a 3-phase transformer and $T_2$ is made of 3 single phase transformers of rating 100 MVA, 127/13.2 kV, 10% reactance. The series reactance of the transmission line is $0.5 thin Omega \/ "km"$. Draw the reactance diagram with all the reactances marked in p.u. Select the generator ratings as base values.
    ],
    answer: answer-box()[
      *1. Base Selection Across Voltage Zones:*
      Choose a common three-phase base power $S_"base" = 300 " MVA"$.
      - *Zone 1 (Generator $G$ and LV side of $T_1$):*
        $ V_"base,1" = 20 " kV" $
      - *Zone 2 (Transmission Line):* Transformer $T_1$ is rated $20 \/ 230 " kV"$, so:
        $ V_"base,2" = 20 times frac(230, 20) = 230 " kV" $
      - *Zone 3 (Motors $M_1, M_2$ and LV side of $T_2$):* Transformer $T_2$ consists of three single-phase units rated $100 " MVA"$, $127 \/ 13.2 " kV"$. From the schematic in Figure Q1, $T_2$ is connected *Y-grounded on the HV (line) side* and *$Delta$ on the LV (motor) side*. Thus, the three-phase bank rating of $T_2$ is:
        $ S_"bank,T2" = 3 times 100 = 300 " MVA" $
        $ V_"LL,HV(T2)" = sqrt(3) times 127 = 219.970 " kV" approx 220 " kV", quad V_"LL,LV(T2)" = 13.2 " kV" $
        Accordingly, the base line-to-line voltage in Zone 3 is:
        $
          V_"base,3" = V_"base,2" times frac(V_"LL,LV(T2)", V_"LL,HV(T2)") = 230 times frac(13.2, 127 sqrt(3)) = 13.802 " kV"
        $

      *2. Per-Unit Reactance Calculations:*
      Using the change-of-base formula $X_"p.u.,new" = X_"p.u.,old" (frac(S_"base,new", S_"base,old")) (frac(V_"base,old", V_"base,new"))^2$:
      - *Generator $G$:*
        $ X''_G = 0.20 " p.u." $
      - *Transformer $T_1$ ($350 " MVA"$, $20 \/ 230 " kV"$, $10\%$):*
        $ X_(T 1) = 0.10 times (frac(300, 350)) times (frac(20, 20))^2 = 0.0857 " p.u." $
      - *Transmission Line ($64 " km"$, $j 0.5 thin Omega \/ "km"$):*
        $ X_"line,actual" = 64 times 0.5 = 32.0 thin Omega $
        $ Z_"base,2" = frac(V_"base,2"^2, S_"base") = frac(230^2, 300) = frac(52900, 300) = 176.333 thin Omega $
        $ X_"line" = frac(32.0, 176.333) = 0.1815 " p.u." $
      - *Transformer $T_2$ ($300 " MVA"$, $219.97 \/ 13.2 " kV"$, $10\%$):*
        $
          X_(T 2) = 0.10 times (frac(300, 300)) times (frac(127 sqrt(3), 230))^2 = 0.10 times (frac(219.970, 230))^2 = 0.0915 " p.u."
        $
      - *Synchronous Motor $M_1$ ($200 " MVA"$, $13.2 " kV"$, $20\%$):*
        $ X''_(M 1) = 0.20 times (frac(300, 200)) times (frac(13.2, 13.802))^2 = 0.2744 " p.u." $
      - *Synchronous Motor $M_2$ ($100 " MVA"$, $13.2 " kV"$, $20\%$):*
        $ X''_(M 2) = 0.20 times (frac(300, 100)) times (frac(13.2, 13.802))^2 = 0.5488 " p.u." $

      *3. Per-Unit Reactance Diagram:*
      #align(center)[
        #canvas(length: 0.72cm, {
          import draw: *

          // Helper for inductor coil (4 bumps) along horizontal segment (x0, y) to (x1, y).
          // Each arc is centred at the midpoint of its sub-span so the four arcs tile the
          // interval [x0, x1] with no gaps.  Arcs bulge upward (start 0deg -> stop 180deg,
          // counter-clockwise through 90deg).
          let h-ind(x0, x1, y, lbl, val) = {
            let w = (x1 - x0) / 4.0
            for i in range(4) {
              let sx = x0 + (i + 0.5) * w
              arc((sx, y), start: 0deg, stop: 180deg, radius: w / 2.0, stroke: navy + 1.2pt)
            }
            content(((x0 + x1) / 2.0, y + 0.55), text(8pt, weight: "bold")[#lbl])
            content(((x0 + x1) / 2.0, y - 0.5), text(7.5pt, fill: navy)[#val])
          }

          // Helper for vertical inductor coil along (x, y1) down to (x, y0).
          // Same midpoint-centring fix as h-ind; arcs bulge right (start -90deg -> stop 90deg,
          // counter-clockwise through 0deg).
          let v-ind(x, y1, y0, lbl, val) = {
            let h = (y1 - y0) / 4.0
            for i in range(4) {
              let sy = y0 + (i + 0.5) * h
              arc((x, sy), start: -90deg, stop: 90deg, radius: h / 2.0, stroke: navy + 1.2pt)
            }
            content((x + 0.65, (y0 + y1) / 2.0 + 0.18), text(8pt, weight: "bold")[#lbl])
            content((x + 0.82, (y0 + y1) / 2.0 - 0.22), text(7.5pt, fill: navy)[#val])
          }

          // Reference bus (bottom)
          line((0, 0), (16.2, 0), stroke: black + 1.4pt)
          content((8.1, -0.42), text(8pt, style: "italic")[Reference Bus (Neutral)])

          // Generator branch (left)
          line((1.2, 0), (1.2, 1.3), stroke: black + 1pt)
          circle((1.2, 2.0), radius: 0.7, stroke: black + 1.2pt, fill: white)
          content((1.2, 2.0), text(9pt, weight: "bold")[$E''_G$])
          line((1.2, 2.7), (1.2, 3.8), stroke: black + 1pt)
          line((1.2, 3.8), (2.2, 3.8), stroke: black + 1pt)

          // X''_G
          h-ind(2.2, 4.0, 3.8, [$j X''_G$], [$j 0.2000$])
          line((4.0, 3.8), (4.8, 3.8), stroke: black + 1pt)

          // X_T1
          h-ind(4.8, 6.6, 3.8, [$j X_(T 1)$], [$j 0.0857$])
          line((6.6, 3.8), (7.4, 3.8), stroke: black + 1pt)

          // X_line
          h-ind(7.4, 9.2, 3.8, [$j X_"line"$], [$j 0.1815$])
          line((9.2, 3.8), (10.0, 3.8), stroke: black + 1pt)

          // X_T2
          h-ind(10.0, 11.8, 3.8, [$j X_(T 2)$], [$j 0.0915$])
          line((11.8, 3.8), (14.6, 3.8), stroke: black + 1pt)

          // Motor M1 branch at x = 12.6
          v-ind(12.6, 3.8, 2.3, [$j X''_(M 1)$], [$j 0.2744$])
          line((12.6, 2.3), (12.6, 1.9), stroke: black + 1pt)
          circle((12.6, 1.35), radius: 0.55, stroke: black + 1.2pt, fill: white)
          content((12.6, 1.35), text(8pt, weight: "bold")[$E''_(M 1)$])
          line((12.6, 0.8), (12.6, 0), stroke: black + 1pt)

          // Motor M2 branch at x = 14.6
          v-ind(14.6, 3.8, 2.3, [$j X''_(M 2)$], [$j 0.5488$])
          line((14.6, 2.3), (14.6, 1.9), stroke: black + 1pt)
          circle((14.6, 1.35), radius: 0.55, stroke: black + 1.2pt, fill: white)
          content((14.6, 1.35), text(8pt, weight: "bold")[$E''_(M 2)$])
          line((14.6, 0.8), (14.6, 0), stroke: black + 1pt)
        })
      ]
      #align(center)[Figure 1: Per-unit reactance diagram ($S_"base" = 300 " MVA"$).]
    ],
  )
]

// ============================================================
// Question 2
// ============================================================
#numed-question(lead: [Medium & Long Transmission Line Models])[
  #sub-question(
    [
      Obtain the ABCD constants for the Nominal $pi$ method of a medium transmission line.
    ],
    answer: answer-box()[
      In the *Nominal $pi$ model* of a medium-length transmission line, the total series impedance $Z = R + j X$ is lumped in the central series branch, while the total shunt admittance $Y = G + j B$ is split into two equal shunt admittances of $Y \/ 2$ connected at the sending and receiving ends:

      #align(center)[
        #canvas(length: 0.85cm, {
          import draw: *

          // Reference rail
          line((0.5, 0), (9.5, 0), stroke: black + 1.1pt)

          // Top line with series Z box
          line((1.0, 2.8), (3.4, 2.8), stroke: black + 1.1pt, mark: (mid: (symbol: "stealth", scale: 0.7)))
          content((2.1, 3.15), text(8.5pt)[$I_S$])
          rect((3.4, 2.45), (6.6, 3.15), stroke: navy + 1.2pt, fill: rgb(240, 246, 255))
          content((5.0, 2.8), text(9pt, weight: "bold")[$Z = R + j X$])
          line((6.6, 2.8), (9.0, 2.8), stroke: black + 1.1pt, mark: (mid: (symbol: "stealth", scale: 0.7)))
          content((7.9, 3.15), text(8.5pt)[$I_R$])

          // Sending shunt Y/2 at x = 2.6
          line((2.6, 2.8), (2.6, 2.1), stroke: black + 1pt)
          rect((2.2, 0.7), (3.0, 2.1), stroke: navy + 1.1pt, fill: rgb(240, 246, 255))
          content((2.6, 1.4), text(8.5pt)[$Y/2$])
          line((2.6, 0.7), (2.6, 0), stroke: black + 1pt)

          // Receiving shunt Y/2 at x = 7.4
          line((7.4, 2.8), (7.4, 2.1), stroke: black + 1pt)
          rect((7.0, 0.7), (7.8, 2.1), stroke: navy + 1.1pt, fill: rgb(240, 246, 255))
          content((7.4, 1.4), text(8.5pt)[$Y/2$])
          line((7.4, 0.7), (7.4, 0), stroke: black + 1pt)

          // Terminal voltage labels
          content((0.9, 1.4), text(9pt, weight: "bold")[$V_S$])
          content((9.1, 1.4), text(9pt, weight: "bold")[$V_R$])
        })
      ]

      *Derivation:*
      1. Current flowing through the receiving-end shunt admittance $Y \/ 2$:
        $ I_(C R) = frac(Y, 2) V_R $
      2. Current flowing in the series branch $Z$:
        $ I_L = I_R + I_(C R) = I_R + frac(Y, 2) V_R $
      3. Sending-end phase voltage $V_S$:
        $ V_S = V_R + Z I_L = V_R + Z(I_R + frac(Y, 2) V_R) = (1 + frac(Y Z, 2)) V_R + Z I_R $
      4. Current flowing through the sending-end shunt admittance $Y \/ 2$:
        $ I_(C S) = frac(Y, 2) V_S = frac(Y, 2) [(1 + frac(Y Z, 2)) V_R + Z I_R] $
      5. Sending-end current $I_S$:
        $ I_S = I_L + I_(C S) = (I_R + frac(Y, 2) V_R) + frac(Y, 2)(1 + frac(Y Z, 2)) V_R + frac(Y Z, 2) I_R $
        $ I_S = Y(1 + frac(Y Z, 4)) V_R + (1 + frac(Y Z, 2)) I_R $

      Comparing with the standard two-port transmission equation $mat(V_S; I_S) = mat(A, B; C, D) mat(V_R; I_R)$, the ABCD parameters are:
      $ A = D = 1 + frac(Y Z, 2), quad B = Z, quad C = Y(1 + frac(Y Z, 4)) $
      *(Check: $A D - B C = (1 + frac(Y Z, 2))^2 - Y Z(1 + frac(Y Z, 4)) = 1 + Y Z + frac(Y^2 Z^2, 4) - Y Z - frac(Y^2 Z^2, 4) = 1$, confirming reciprocity and symmetry.)*
    ],
  )

  #sub-question(
    [
      A 60 Hz, 250 km long transmission line delivers a load of 50 MW at 208 kV, with 0.8 power factor lagging. Resistance of the line is $33 thin Omega$, reactance is $104 thin Omega$ and total shunt admittance due to charging capacitance is $10^(-3) thin "S"$. Find the sending-end voltage, current, power and power factor using:
      (i) short line approximation,
      (ii) nominal $pi$ method,
      (iii) exact transmission line equations.
    ],
    answer: answer-box()[
      *Common Receiving-End Quantities (Per-Phase Basis):*
      - Total series impedance: $Z = 33 + j 104 = 109.110 angle 72.396 degree thin Omega$.
      - Total shunt admittance: $Y = j 10^(-3) = 0.001 angle 90 degree thin "S"$.
      - Receiving-end phase voltage (taking $V_R$ as reference):
        $ V_R = frac(208 " kV", sqrt(3)) = 120.089 angle 0 degree " kV" $
      - Receiving-end load current ($P_R = 50 " MW"$, $cos phi_R = 0.8$ lagging $arrow.r.double phi_R = 36.870 degree$):
        $
          I_R = frac(P_R, sqrt(3) V_(R,"LL") cos phi_R) = frac(50 times 10^6, sqrt(3)(208 times 10^3)(0.8)) = 173.483 angle -36.870 degree " A" = 138.786 - j 104.090 " A"
        $

      ---
      *(i) Short-Line Approximation ($A = D = 1$, $B = Z$, $C = 0$):*
      - *Sending-end voltage:*
        $ V_S = V_R + Z I_R = 120089 + (33 + j 104)(138.786 - j 104.090) $
        $ V_S = 120089 + (15405.3 + j 10998.8) = 135494 + j 10998.8 = 135.940 angle 4.641 degree " kV" $
        $ V_(S,"LL") = sqrt(3) times 135.940 = 235.455 " kV" $
      - *Sending-end current:*
        $ I_S = I_R = 173.483 angle -36.870 degree " A" $
      - *Sending-end power factor:*
        $ "pf"_S = cos(4.641 degree - (-36.870 degree)) = cos(41.511 degree) = 0.7488 " lagging" $
      - *Sending-end three-phase active power:*
        $ P_S = sqrt(3) V_(S,"LL") |I_S| "pf"_S = sqrt(3)(235.455)(173.483)(0.7488) = 52.980 " MW" $
        *(Check: $P_S = P_R + 3 |I_R|^2 R = 50 + 3(173.483)^2 (33) times 10^(-6) = 50 + 2.980 = 52.980 " MW"$.)*

      ---
      *(ii) Nominal $pi$ Method:*
      - *ABCD constants:*
        $ Y Z = (j 0.001)(33 + j 104) = -0.104 + j 0.033 $
        $ A = D = 1 + frac(Y Z, 2) = 1 + (-0.052 + j 0.0165) = 0.94800 + j 0.01650 = 0.94814 angle 0.997 degree $
        $ B = Z = 33 + j 104 = 109.110 angle 72.396 degree thin Omega $
        $
          C = Y(1 + frac(Y Z, 4)) = j 0.001 (0.97400 + j 0.00825) = (-0.00825 + j 0.97400) times 10^(-3) = 9.7403 times 10^(-4) angle 90.485 degree thin "S"
        $
      - *Sending-end voltage:*
        $ V_S = A V_R + B I_R = (0.94800 + j 0.01650)(120089) + (15405.3 + j 10998.8) $
        $ V_S = (113844 + j 1981.5) + (15405.3 + j 10998.8) = 129250 + j 12980.3 = 129.900 angle 5.735 degree " kV" $
        $ V_(S,"LL") = sqrt(3) times 129.900 = 224.993 " kV" $
      - *Sending-end current:*
        $ I_S = C V_R + D I_R = (-0.9907 + j 116.967) + (133.297 - j 96.387) $
        $ I_S = 132.306 + j 20.580 = 133.887 angle 8.842 degree " A" $
      - *Sending-end power factor:*
        $ "pf"_S = cos(5.735 degree - 8.842 degree) = cos(-3.107 degree) = 0.9985 " leading" $
      - *Sending-end three-phase active power:*
        $ P_S = sqrt(3) V_(S,"LL") |I_S| "pf"_S = sqrt(3)(224.993)(133.887)(0.9985) = 52.099 " MW" $

      ---
      *(iii) Exact Transmission Line Equations:*
      - *Propagation constant $gamma ell$ and characteristic impedance $Z_c$:*
        $
          gamma ell = sqrt(Y Z) = sqrt(-0.104 + j 0.033) = sqrt(0.109110 angle 162.396 degree) = 0.33032 angle 81.198 degree = 0.05055 + j 0.32643 " rad"
        $
        $
          Z_c = sqrt(frac(Z, Y)) = sqrt(frac(109.110 angle 72.396 degree, 0.001 angle 90 degree)) = 330.318 angle -8.802 degree = 326.428 - j 50.547 thin Omega
        $
      - *Exact ABCD constants:*
        $ A = D = cosh(gamma ell) = 0.94840 + j 0.01622 = 0.94854 angle 0.980 degree $
        $ B = Z_c sinh(gamma ell) = 31.865 + j 102.385 = 107.230 angle 72.712 degree thin Omega $
        $
          C = frac(sinh(gamma ell), Z_c) = (-0.0053 + j 0.9826) times 10^(-3) = 9.8261 times 10^(-4) angle 90.309 degree thin "S"
        $
      - *Sending-end voltage:*
        $
          V_S = A V_R + B I_R = (113892 + j 1947.8) + (15079.9 + j 10892.5) = 128972 + j 12840.3 = 129.610 angle 5.685 degree " kV"
        $
        $ V_(S,"LL") = sqrt(3) times 129.610 = 224.491 " kV" $
      - *Sending-end current:*
        $
          I_S = C V_R + D I_R = (-0.636 + j 117.999) + (133.314 - j 96.453) = 132.678 + j 21.546 = 134.398 angle 9.226 degree " A"
        $
      - *Sending-end power factor:*
        $ "pf"_S = cos(5.685 degree - 9.226 degree) = cos(-3.541 degree) = 0.9981 " leading" $
      - *Sending-end three-phase active power:*
        $ P_S = sqrt(3) V_(S,"LL") |I_S| "pf"_S = sqrt(3)(224.491)(134.398)(0.9981) = 52.158 " MW" $

      *Comparison Summary Table:*
      #align(center)[
        #table(
          columns: 5,
          stroke: 0.6pt,
          [*Method*], [*$V_(S,"LL")$ (kV)*], [*$I_S$ (A)*], [*$P_S$ (MW)*], [*Sending-End PF*],
          [(i) Short Line],
          [$235.46 angle 4.64 degree$],
          [$173.48 angle -36.87 degree$],
          [$52.980$],
          [$0.7488$ lagging],

          [(ii) Nominal $pi$],
          [$224.99 angle 5.74 degree$],
          [$133.89 angle 8.84 degree$],
          [$52.099$],
          [$0.9985$ leading],

          [(iii) Exact Line],
          [$224.49 angle 5.69 degree$],
          [$134.40 angle 9.23 degree$],
          [$52.158$],
          [$0.9981$ leading],
        )
      ]
    ],
  )
]
