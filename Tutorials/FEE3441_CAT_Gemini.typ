#import "@local/assignment-template:0.1.0": *
#import "@local/calc-helpers:0.4.0": *
#import "@preview/cetz:0.5.3": canvas, draw

#let info = toml("personal-info.toml")
#show: assignment.with(
  reg-no: info.reg_no,
  assignment-name: "FEE 3441: AC Machines II C.A.T",
)

// ============================================================
// Question 1
// ============================================================
#numed-question(lead: [Three-Phase Induction Motor Torque Theory])[
  #sub-question(
    [
      Describe the process of production of starting torque by rotating magnetic field when a 3-phase voltage is applied to an induction motor. Include diagrams of the electro-magnetic fields created during the process.
    ],
    answer: answer-box()[
      *1. Production of the Rotating Magnetic Field (RMF):*
      When a balanced three-phase voltage supply is applied to a symmetrical three-phase stator winding whose phase axes ($A$, $B$, $C$) are displaced by $120 degree$ electrically in space, balanced three-phase currents flow:
      $
        i_A(t) = I_m sin(omega t), quad i_B(t) = I_m sin(omega t - 120 degree), quad i_C(t) = I_m sin(omega t - 240 degree)
      $
      Each phase produces a pulsating MMF along its winding axis. At any instant, the vector sum of these three spatially displaced pulsating MMFs yields a resultant magnetic field of *constant amplitude* ($F_"res" = 1.5 F_m$) that rotates smoothly in space at the synchronous speed $n_s = frac(120 f, P)$ rpm:
      - At $omega t = 30 degree$: $i_A = +0.5 I_m$, $i_B = -I_m$, $i_C = +0.5 I_m$ $arrow.r.double$ resultant field $B_s$ points vertically upward ($90 degree$).
      - At $omega t = 90 degree$: $i_A = +I_m$, $i_B = -0.5 I_m$, $i_C = -0.5 I_m$ $arrow.r.double$ resultant field $B_s$ has rotated clockwise by $60 degree$ (to $30 degree$).
      - At $omega t = 150 degree$: $i_A = +0.5 I_m$, $i_B = +0.5 I_m$, $i_C = -I_m$ $arrow.r.double$ resultant field $B_s$ has rotated another $60 degree$ clockwise (to $-30 degree$).

      *2. Electromagnetic Induction & Starting Torque Mechanism:*
      1. At standstill ($n_r = 0$, slip $s = 1$), the rotating stator flux $B_s$ sweeps past the stationary rotor conductors at synchronous speed $n_s$.
      2. By Faraday's Law of Electromagnetic Induction ($e = (arrow(v) times arrow(B)) dot arrow(ell)$), an alternating EMF is induced in the rotor bars at supply frequency $f_r = s f = f$.
      3. Because the rotor circuit is closed (via end-rings in a squirrel-cage rotor or external resistances in a wound rotor), induced rotor currents $I_R$ circulate through the rotor conductors.
      4. By Lorentz's Force Law ($arrow(F) = I_R (arrow(ell) times arrow(B)_s)$) and Lenz's Law, the interaction between the current-carrying rotor bars and the air-gap magnetic field produces a tangential electromagnetic force—and hence a net *starting torque*—that accelerates the rotor in the *same direction* as the rotating magnetic field so as to reduce the relative speed between them.

      #align(center)[
        #canvas(length: 0.72cm, {
          import draw: *

          let draw-rmf-step(cx, title, ang, ia_sign, ib_sign, ic_sign) = {
            // Stator outer & inner circles
            circle((cx, 0), radius: 1.65, stroke: black + 1.1pt, fill: rgb(248, 250, 252))
            circle((cx, 0), radius: 1.15, stroke: gray + 0.8pt, fill: white)
            // Rotor circle with bars
            circle((cx, 0), radius: 0.65, stroke: navy + 1pt, fill: rgb(235, 242, 252))

            // Phase coil indicators (A top/bottom, B at -30/150, C at -150/30)
            content((cx, 1.38), text(7pt, weight: "bold")[A#ia_sign])
            content((cx - 1.2, -0.7), text(7pt, weight: "bold")[B#ib_sign])
            content((cx + 1.2, -0.7), text(7pt, weight: "bold")[C#ic_sign])

            // Resultant B_s vector
            let dx = 1.05 * calc.cos(ang)
            let dy = 1.05 * calc.sin(ang)
            line((cx - dx * 0.4, -dy * 0.4), (cx + dx, dy), stroke: red + 1.6pt, mark: (
              end: "stealth",
              scale: 0.7,
              fill: red,
            ))
            content((cx + dx * 1.15, dy * 1.15), text(7.5pt, fill: red, weight: "bold")[$B_s$])

            // Curved torque arrow
            arc(
              (cx + 0.82 * calc.cos(45deg), 0.82 * calc.sin(45deg)),
              start: 45deg,
              stop: -35deg,
              radius: 0.82,
              stroke: navy + 1pt,
              mark: (end: "stealth", scale: 0.55, fill: navy),
            )
            content((cx, -2.1), text(8pt)[#title])
          }

          draw-rmf-step(0, [$(a) omega t = 30 degree$], 90deg, [($+$)], [($-$)], [($+$)])
          draw-rmf-step(4.6, [$(b) omega t = 90 degree$], 30deg, [($+$)], [($-$)], [($-$)])
          draw-rmf-step(9.2, [$(c) omega t = 150 degree$], -30deg, [($+$)], [($+$)], [($-$)])
        })
      ]
      #align(
        center,
      )[Figure 1: Clockwise rotation of the resultant stator field $B_s$ and induced starting torque direction.]
    ],
  )

  #sub-question(
    [
      Figure Q1 shows the rotor equivalent circuit model of a 3-phase induction motor.
      (i) Define each of the variables shown in Figure Q1.
      (ii) Derive the expression for gross torque developed, using the information in Figure Q1.
      (iii) From the torque equation derived in part (ii) above, show the expressions for starting torque ($tau_"start"$) and maximum torque ($tau_"Max"$).
      (iv) Hence show that the following is true, where $a$ is a function of the rotor parameters:
      $ frac(tau_"Start", tau_"Max") = frac(2a, 1 + a^2) $
    ],
    answer: answer-box()[
      *(i) Definition of Variables in Figure Q1:*
      - $s$: Per-unit *rotor slip*, defined as $s = frac(n_s - n_r, n_s) = frac(omega_s - omega_r, omega_s)$.
      - $E_(R 0)$: Standstill ($s = 1$) induced *EMF per phase* in the rotor.
      - $E_R = s E_(R 0)$: Induced *EMF per phase* in the rotor at operating slip $s$.
      - $R_R$: Rotor *resistance per phase* (assumed constant).
      - $X_(R 0)$: Standstill ($s = 1$) *leakage reactance per phase* of the rotor at stator frequency $f$.
      - $X_R = s X_(R 0)$: Rotor *leakage reactance per phase* at slip frequency $s f$.
      - $I_R$: *Rotor current per phase* at slip $s$.

      ---
      *(ii) Derivation of Gross Developed Torque ($tau_"dev"$):*
      From the per-phase rotor circuit in Figure Q1, the magnitude of the rotor current per phase is:
      $ I_R = frac(E_R, sqrt(R_R^2 + X_R^2)) = frac(s E_(R 0), sqrt(R_R^2 + (s X_(R 0))^2)) $
      For a 3-phase rotor, the total *air-gap power* $P_"ag"$ transferred across the air gap from the stator to the rotor is:
      $
        P_"ag" = 3 I_R^2 frac(R_R, s) = 3 [frac(s^2 E_(R 0)^2, R_R^2 + s^2 X_(R 0)^2)] frac(R_R, s) = frac(3 s E_(R 0)^2 R_R, R_R^2 + s^2 X_(R 0)^2)
      $
      Since gross developed mechanical power is $P_"conv" = (1 - s) P_"ag"$ and rotor mechanical angular speed is $omega_m = (1 - s) omega_s$ (where $omega_s = frac(2 pi n_s, 60)$ is synchronous angular velocity in rad/s), the gross developed torque is:
      $
        tau_"dev" = frac(P_"conv", omega_m) = frac((1 - s) P_"ag", (1 - s) omega_s) = frac(P_"ag", omega_s) = frac(3 s E_(R 0)^2 R_R, omega_s (R_R^2 + s^2 X_(R 0)^2))
      $

      ---
      *(iii) Expressions for Starting Torque ($tau_"start"$) and Maximum Torque ($tau_"Max"$):*
      - *Starting torque ($tau_"start"$):* At starting, the rotor is stationary ($n_r = 0 => s = 1$). Substituting $s = 1$ into $tau_"dev"$ gives:
        $ tau_"start" = frac(3 E_(R 0)^2 R_R, omega_s (R_R^2 + X_(R 0)^2)) $
      - *Maximum torque ($tau_"Max"$):* Differentiating $tau_"dev"(s)$ with respect to slip $s$ and setting $frac(d tau_"dev", d s) = 0$:
        $
          frac(d tau_"dev", d s) = frac(3 E_(R 0)^2 R_R, omega_s) dot frac((R_R^2 + s^2 X_(R 0)^2)(1) - s(2 s X_(R 0)^2), (R_R^2 + s^2 X_(R 0)^2)^2) = 0
        $
        $ arrow.r.double R_R^2 - s_"max"^2 X_(R 0)^2 = 0 arrow.r.double s_"max" = frac(R_R, X_(R 0)) $
        Substituting $s = s_"max" = frac(R_R, X_(R 0))$ back into $tau_"dev"$ gives the maximum (pull-out) torque:
        $
          tau_"Max" = frac(3 (frac(R_R, X_(R 0))) E_(R 0)^2 R_R, omega_s [R_R^2 + (frac(R_R, X_(R 0)))^2 X_(R 0)^2]) = frac(3 E_(R 0)^2 (frac(R_R^2, X_(R 0))), omega_s (2 R_R^2)) = frac(3 E_(R 0)^2, 2 omega_s X_(R 0))
        $
      ---
      *(iv) Ratio of Starting Torque to Maximum Torque:*
      Dividing $tau_"Start"$ by $tau_"Max"$ from part (iii):
      $
        frac(tau_"Start", tau_"Max") = frac(frac(3 E_(R 0)^2 R_R, omega_s (R_R^2 + X_(R 0)^2)), frac(3 E_(R 0)^2, 2 omega_s X_(R 0))) = frac(2 R_R X_(R 0), R_R^2 + X_(R 0)^2)
      $
      Dividing both numerator and denominator by $X_(R 0)^2$:
      $ frac(tau_"Start", tau_"Max") = frac(2 (frac(R_R, X_(R 0))), 1 + (frac(R_R, X_(R 0)))^2) $
      Defining $a = frac(R_R, X_(R 0)) = s_"max"$, we obtain:
      $ frac(tau_"Start", tau_"Max") = frac(2a, 1 + a^2) quad ("Q.E.D.") $
    ],
  )

  #sub-question(
    [
      A 3-phase induction motor at rated voltage and frequency has a maximum torque of 275% and a starting torque of 125% of full-load torque. Assuming constant rotor resistance and neglecting stator resistance and rotational losses, determine the slip at maximum torque.
    ],
    answer: answer-box()[
      Given $tau_"Max" = 2.75 thin tau_"fl"$ and $tau_"Start" = 1.25 thin tau_"fl"$, their ratio is:
      $ frac(tau_"Start", tau_"Max") = frac(1.25 thin tau_"fl", 2.75 thin tau_"fl") = frac(5, 11) $

      Using the relation derived in part (b)(iv) with $a = s_"max"$ (since stator resistance is neglected):
      $ frac(2 s_"max", 1 + s_"max"^2) = frac(5, 11) $
      Cross-multiplying gives the quadratic equation:
      $ 5 s_"max"^2 - 22 s_"max" + 5 = 0 $
      Solving via the quadratic formula:
      $
        s_"max" = frac(22 plus.minus sqrt(22^2 - 4(5)(5)), 2(5)) = frac(22 plus.minus sqrt(384), 10) = frac(22 plus.minus 19.5959, 10)
      $
      This yields two roots:
      - $s_"max,1" = frac(22 - 19.5959, 10) = 0.2404$ (or $24.04\%$),
      - $s_"max,2" = frac(22 + 19.5959, 10) = 4.1596$ (physically invalid for motoring operation since $0 < s_"max" < 1$).

      Therefore, the slip at maximum torque is *$s_"max" = 0.2404$* (or *$24.04\%$*).
    ],
  )
]

// ============================================================
// Question 2
// ============================================================
#numed-question(lead: [Single-Phase Induction Motors & Speed Control])[
  #sub-question(
    [
      The single-phase induction motor has no intrinsic starting torque. Discuss, with appropriate diagrams, three techniques commonly used to start this type of motor.
    ],
    answer: answer-box()[
      By Double-Revolving Field Theory, a single-phase stator winding produces two equal and opposite rotating magnetic fields ($B_f$ and $B_b$), yielding zero net torque at standstill ($s = 1$). To create starting torque, an auxiliary spatial and phase displacement is introduced using an *auxiliary (starting) winding* placed $90 degree$ electrically from the *main (running) winding*:

      1. *Split-Phase (Resistance-Start) Motor:*
        - The auxiliary winding is wound with fewer turns of thinner wire, giving it a *high resistance-to-reactance ratio* ($R_a \/ X_a > R_m \/ X_m$).
        - Consequently, the auxiliary current $I_a$ leads the main winding current $I_m$ by a phase angle $alpha approx 25 degree - 35 degree$, creating a weak elliptical rotating field at start.
        - A centrifugal switch disconnects the auxiliary winding at $approx 75\% - 80\%$ of synchronous speed.

      2. *Capacitor-Start Motor:*
        - A high-value electrolytic capacitor $C_s$ is connected in series with the auxiliary winding and a centrifugal switch.
        - $C_s$ shifts $I_a$ ahead of the supply voltage $V$ so that the phase angle between $I_a$ and $I_m$ approaches the ideal *$90 degree$ quadrature*, producing a nearly circular rotating field and *very high starting torque* ($300\% - 400\%$ of rated torque).

      3. *Shaded-Pole Motor:*
        - Used in low-power fractional-horsepower applications, each salient stator pole has a slot cut across one portion of its face surrounded by a closed copper *shading coil*.
        - By Lenz's law, induced currents in the shading ring oppose the change of flux in the shaded portion, delaying its flux peak relative to the unshaded portion. The resulting magnetic flux sweeps continuously from the unshaded to the shaded side of each pole, producing a small starting torque without switches or capacitors.

      #align(center)[
        #canvas(length: 0.72cm, {
          import draw: *

          // --- Diagram 1: Split-Phase ---
          content((2.1, 3.6), text(8pt, weight: "bold")[(a) Split-Phase])
          line((0.2, 2.8), (4.0, 2.8), stroke: black + 1pt)
          line((0.2, 0.4), (4.0, 0.4), stroke: black + 1pt)
          content((0.35, 1.6), text(8pt)[$V$])
          // Main winding
          line((1.2, 2.8), (1.2, 2.1), stroke: black + 1pt)
          rect((0.85, 1.1), (1.55, 2.1), stroke: navy + 1.1pt, fill: rgb(240, 246, 255))
          content((1.2, 1.6), text(7.5pt)[Main])
          line((1.2, 1.1), (1.2, 0.4), stroke: black + 1pt)
          // Aux winding + centrifugal switch
          line((3.0, 2.8), (3.0, 2.35), stroke: black + 1pt)
          line((3.0, 2.35), (3.3, 2.0), stroke: red + 1.2pt) // switch
          line((3.0, 1.95), (3.0, 1.7), stroke: black + 1pt)
          rect((2.65, 0.8), (3.35, 1.7), stroke: navy + 1.1pt, fill: rgb(240, 246, 255))
          content((3.0, 1.25), text(7.5pt)[Aux])
          line((3.0, 0.8), (3.0, 0.4), stroke: black + 1pt)

          // --- Diagram 2: Capacitor-Start ---
          content((7.1, 3.6), text(8pt, weight: "bold")[(b) Capacitor-Start])
          line((5.2, 2.8), (9.0, 2.8), stroke: black + 1pt)
          line((5.2, 0.4), (9.0, 0.4), stroke: black + 1pt)
          content((5.35, 1.6), text(8pt)[$V$])
          // Main winding
          line((6.2, 2.8), (6.2, 2.1), stroke: black + 1pt)
          rect((5.85, 1.1), (6.55, 2.1), stroke: navy + 1.1pt, fill: rgb(240, 246, 255))
          content((6.2, 1.6), text(7.5pt)[Main])
          line((6.2, 1.1), (6.2, 0.4), stroke: black + 1pt)
          // Capacitor + Switch + Aux
          line((8.0, 2.8), (8.0, 2.45), stroke: black + 1pt)
          line((7.75, 2.45), (8.25, 2.45), stroke: navy + 1.3pt)
          line((7.75, 2.30), (8.25, 2.30), stroke: navy + 1.3pt)
          content((8.55, 2.38), text(7.5pt)[$C_s$])
          line((8.0, 2.30), (8.0, 2.05), stroke: black + 1pt)
          line((8.0, 2.05), (8.3, 1.75), stroke: red + 1.2pt)
          line((8.0, 1.70), (8.0, 1.45), stroke: black + 1pt)
          rect((7.65, 0.65), (8.35, 1.45), stroke: navy + 1.1pt, fill: rgb(240, 246, 255))
          content((8.0, 1.05), text(7.5pt)[Aux])
          line((8.0, 0.65), (8.0, 0.4), stroke: black + 1pt)

          // --- Diagram 3: Shaded-Pole ---
          content((12.4, 3.6), text(8pt, weight: "bold")[(c) Shaded-Pole])
          rect((11.2, 2.2), (13.6, 3.1), stroke: black + 1.1pt, fill: rgb(245, 245, 245))
          line((12.7, 2.2), (12.7, 2.7), stroke: black + 1.1pt)
          rect((12.7, 2.05), (13.75, 2.45), stroke: red + 1.3pt, fill: none)
          content((13.9, 1.8), text(7pt, fill: red)[Shading coil])
          circle((12.4, 1.0), radius: 0.75, stroke: navy + 1.1pt, fill: rgb(235, 242, 252))
          content((12.4, 1.0), text(7.5pt)[Rotor])
          line((11.5, 1.95), (13.3, 1.95), stroke: navy + 1pt, mark: (end: "stealth", scale: 0.6, fill: navy))
        })
      ]
      #align(center)[Figure 2: Three starting methods for single-phase induction motors.]
    ],
  )

  #sub-question(
    [
      Discuss each of the following methods of controlling the speed of an induction motor: pole changing; stator voltage control; supply frequency control; rotor resistance control.
    ],
    answer: answer-box()[
      The rotor speed of an induction motor is governed by $n_r = (1 - s) frac(120 f, P)$, allowing control via either synchronous speed ($f, P$) or slip ($s$):

      1. *Pole Changing:*
        - By reconnecting stator coil groups (e.g., via consequent-pole switching or separate windings), the number of magnetic poles $P$ is altered in discrete steps (typically $2:1$ ratios such as $4 \/ 8$ poles).
        - *Characteristics:* Changes synchronous speed $n_s = 120 f \/ P$ in discrete steps with high efficiency; restricted to squirrel-cage motors and provides only discrete speed steps rather than continuous control.

      2. *Stator Voltage Control:*
        - Since developed torque varies with the square of the applied stator voltage ($tau_"dev" prop V_1^2$), reducing $V_1$ (via autotransformers or solid-state AC voltage controllers) lowers the torque-speed curve so a given load torque is met at a *higher slip* (lower speed).
        - *Characteristics:* Simple and inexpensive, suitable mainly for fan/pump loads ($tau_L prop n^2$); limited speed range because pull-out torque drops rapidly ($prop V_1^2$) and rotor copper losses ($s P_"ag"$) rise at high slip.

      3. *Supply Frequency Control ($V \/ f$ Control):*
        - Varying supply frequency $f$ via a variable-frequency drive (VFD) directly adjusts synchronous speed $n_s = 120 f \/ P$.
        - To avoid magnetic core saturation below base speed, the terminal voltage is varied proportionally to frequency ($frac(V_1, f) = "constant"$) to maintain constant air-gap flux $Phi_m$ and constant maximum torque; above base speed, $V_1$ is held at rated value (field-weakening constant-power region).
        - *Characteristics:* Provides smooth, wide-range, high-efficiency speed control with full rated torque capability.

      4. *Rotor Resistance Control:*
        - Applicable only to *wound-rotor (slip-ring)* induction motors by inserting external three-phase resistors in series with the rotor circuit via slip rings.
        - Increasing $R_R$ increases the slip at maximum torque ($s_"max" = frac(R_R, X_(R 0))$) without changing $tau_"Max"$, shifting the operating point to higher slip (lower speed) while also boosting starting torque.
        - *Characteristics:* Poor efficiency at low speeds due to heavy $I_R^2 R_"ext"$ dissipation in the external resistors (unless slip power is recovered via a Scherbius/Kramer drive).
    ],
  )

  #sub-question(
    [
      A single phase, 240 V, 50 Hz two-pole, capacitor-start induction motor has the following main-winding impedances:
      $
        R_1 = 1.5 thin Omega, quad R_2 = 1.4 thin Omega, quad X_1 = 1.6 thin Omega, quad X_2 = 2.0 thin Omega, quad X_m = 150 thin Omega
      $
      At a slip of $0.040$, the motor's rotational losses are $350 " W"$. The rotational losses may be assumed constant over the normal operating range of the motor. Find the following quantities for this motor:
      (i) Input power,
      (ii) Air-gap power,
      (iii) $P_"conv"$,
      (iv) $P_"out"$,
      (v) $tau_"ind"$,
      (vi) $tau_"load"$,
      (vii) Overall motor efficiency,
      (viii) Stator power factor.
    ],
    answer: answer-box()[
      *Equivalent Circuit Analysis (Double-Revolving Field Model at $s = 0.040$):*
      At running slip $s = 0.040$, the centrifugal switch is open so only the main winding is energized ($V_1 = 240 angle 0 degree " V"$).
      - Synchronous speed for $P = 2$ poles, $f = 50 " Hz"$:
        $
          n_"sync" = frac(120 f, P) = frac(120 times 50, 2) = 3000 " rpm", quad omega_"sync" = frac(2 pi (3000), 60) = 100 pi = 314.159 " rad/s"
        $
      - Rotor mechanical angular speed:
        $ omega_m = (1 - s) omega_"sync" = (1 - 0.040)(314.159) = 301.593 " rad/s" quad (n_m = 2880 " rpm") $

      *1. Forward and Backward Branch Impedances:*
      - *Forward rotor branch ($Z_(2f) = frac(R_2, s) + j X_2$):*
        $ Z_(2f) = frac(1.4, 0.040) + j 2.0 = 35.0 + j 2.0 thin Omega $
        $
          Z_f = frac(j X_m Z_(2f), j X_m + Z_(2f)) = frac((j 150)(35.0 + j 2.0), 35.0 + j 152.0) = frac(-300 + j 5250, 35.0 + j 152.0) = 32.369 + j 9.427 thin Omega
        $
        Thus, the halved forward impedance is $0.5 Z_f = 16.184 + j 4.714 thin Omega$ ($R_f = 16.184 thin Omega$).

      - *Backward rotor branch ($Z_(2b) = frac(R_2, 2 - s) + j X_2$):*
        $ Z_(2b) = frac(1.4, 2 - 0.040) + j 2.0 = frac(1.4, 1.960) + j 2.0 = 0.7143 + j 2.0 thin Omega $
        $
          Z_b = frac(j X_m Z_(2b), j X_m + Z_(2b)) = frac((j 150)(0.7143 + j 2.0), 0.7143 + j 152.0) = 0.6956 + j 1.9770 thin Omega
        $
        Thus, the halved backward impedance is $0.5 Z_b = 0.3478 + j 0.9885 thin Omega$ ($R_b = 0.3478 thin Omega$).

      - *Total input impedance and stator current:*
        $ Z_"in" = (R_1 + j X_1) + 0.5 Z_f + 0.5 Z_b $
        $
          Z_"in" = (1.5 + j 1.6) + (16.184 + j 4.714) + (0.348 + j 0.989) = 18.032 + j 7.302 = 19.455 angle 22.045 degree thin Omega
        $
        $
          I_1 = frac(V_1, Z_"in") = frac(240 angle 0 degree, 19.455 angle 22.045 degree) = 12.337 angle -22.045 degree " A"
        $

      ---
      *2. Computed Motor Quantities:*
      - *(i) Input power ($P_"in"$):*
        $ P_"in" = V_1 |I_1| cos theta_1 = 240 times 12.3365 times cos(22.045 degree) = 2744.29 " W" $
      - *(ii) Net air-gap power ($P_"ag"$):*
        $ P_("ag",f) = |I_1|^2 R_f = (12.3365)^2 (16.1844) = 2463.07 " W" $
        $ P_("ag",b) = |I_1|^2 R_b = (12.3365)^2 (0.3478) = 52.93 " W" $
        $ P_"ag" = P_("ag",f) - P_("ag",b) = 2463.07 - 52.93 = 2410.14 " W" $
      - *(iii) Converted mechanical power ($P_"conv"$):*
        $ P_"conv" = (1 - s) P_"ag" = (1 - 0.040)(2410.14) = 2313.74 " W" $
      - *(iv) Output shaft power ($P_"out"$):*
        $ P_"out" = P_"conv" - P_"rot" = 2313.74 - 350 = 1963.74 " W" $
      - *(v) Induced (developed) torque ($tau_"ind"$):*
        $
          tau_"ind" = frac(P_"conv", omega_m) = frac(P_"ag", omega_"sync") = frac(2410.14, 314.159) = 7.672 " N" dot "m"
        $
      - *(vi) Load (shaft) torque ($tau_"load"$):*
        $ tau_"load" = frac(P_"out", omega_m) = frac(1963.74, 301.593) = 6.511 " N" dot "m" $
      - *(vii) Overall motor efficiency ($eta$):*
        $ eta = frac(P_"out", P_"in") times 100\% = frac(1963.74, 2744.29) times 100\% = 71.56\% $
      - *(viii) Stator power factor:*
        $ "pf" = cos(22.045 degree) = 0.9269 " lagging" $
    ],
  )
]
