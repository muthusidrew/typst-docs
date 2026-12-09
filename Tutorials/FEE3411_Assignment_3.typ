#import "@local/assignment-template:0.1.0": *
#import "@local/calc-helpers:0.4.0": *

#let info = toml("personal-info.toml")
#show: assignment.with(
  reg-no: info.reg_no, // replace with your registration number
  assignment-name: "FEE3411 Assignment 3",
)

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
          [5], [1], [4], [3],
          [4], [2], [6], [9],
          [3], [#((8 - 6) / 2)], [#((6 - 9) / 2)], [0],
          [2], [#((6 + 3) / 1)], [#((9 - 0) / 1)], [0],
          [1], [#((-13.5 - 9) / 9)], [0], [0],
          [0], [#((-2.5 * 9 - 0) / -2.5)], [0], [0],
        )
      ]
      Since there are two sign changes from 9 to -2.5 and from -2.5 to 9 there are two roots in the right hand plane.
    ],
  )

  #sub-question(
    [
      Construct the Routh array for
      $ Delta(s) = s^5 + 3s^4 + 4s^3 + 12s^2 + 5s + 15 . $
      You will meet a special case. Handle it, state how many roots lie in the right half plane, and — this is the point of the question — say precisely what the special case tells you about the geometry of the root set. Is this system marginally stable?
    ],
    answer: answer-box()[
      #align(center)[
        #routh-array((1, 3, 4, 12, 5, 15))
      ]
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

    ],
  )

  #sub-question(
    [
      Determine the system type and the velocity error constant $K_v$, and hence the steady-state error to a unit-ramp input as a function of $K$. Using (a), state the smallest ramp error this loop can achieve while remaining stable.
    ],
    answer: answer-box()[

    ],
  )

  #sub-question(
    [
      A specification requires every closed-loop pole to lie to the left of $s = -1$. By substituting $s = z - 1$ and applying Routh–Hurwitz to the result, find the range of $K$ that meets it.
    ],
    answer: answer-box()[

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

    ],
  )

  #sub-question(
    [
      Find the asymptote angles and the centroid $sigma_a$.
    ],
    answer: answer-box()[

    ],
  )

  #sub-question(
    [
      Show that there is no breakaway point on the real axis.
    ],
    answer: answer-box()[

    ],
  )

  #sub-question(
    [
      Compute the angle of departure from the open-loop pole in the upper half plane.
    ],
    answer: answer-box()[

    ],
  )

  #sub-question(
    [
      Find the gain and frequency at the imaginary-axis crossing, and hence sketch the locus.
    ],
    answer: answer-box()[
      #v(5cm)
      #align(center)[Figure placeholder: root locus]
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
      #v(5cm)
      #align(center)[Figure placeholder: stable region in $(a,K)$ plane]
    ],
  )

  #sub-question(
    [
      Show that at the upper gain limit the system oscillates at $omega = 2$ rad/s whatever the value of $a$.
    ],
    answer: answer-box()[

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
      #v(5cm)
      #align(center)[Figure placeholder: root locus for $a = 8$]
    ],
  )
]
