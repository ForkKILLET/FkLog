#set page(margin: 1cm, paper: "a4", numbering: "1")

#show math.equation.where(block: true): el => [
  #block(width: 100%, inset: 0em, [
    #set align(center)
    #el
  ])
]
#show math.equation.where(block: false): math.display

#import "../../typst/basic.typ": *

#let solution = [*Solution.*]
#let proof = [*Proof.*]

#let ointc = $oint_C$
#let Int = math.op("Int")
#let Res = math.op("Res")

= 3 Complex Integrals

- Cauchy integral formula

  $ f(z_0) = 1 / (2 π ii) ointc f(z) / (z - z_0) dif z $

- Cauchy integral formula for derivatives

  $ f^((n)) (z_0) = (n!) / (2 π ii) ointc f(z) / (z - z_0)^(n+1) dif z $

#pagebreak()

= Exercise

A5. Prove $ointc dash(z) dif z = 2 π ii, C: |z| = 1$ by Cauchy integral formula.

  #proof

  $ z dash(z) &= |z|^2 = 1 \
    dash(z) &= 1/z \

    I
    &= ointc 1/z dif z \
    &= ointc f(z) / (z - 0) dif z quad (f(z) := 1) \
    &= 2 π ii f(0) \
    &= 2 π ii
  $

A8. Compute the following integrals.

  (1) $ointc (ee^z) / (z - 2) dif z, C: |z - 2| = 1.$

  #solution

  $ I
    = 2 π ii at(ee^z, z=2)
    = 2 π ee^2 ii
  $

  (2) $ointc (cos π z) / (z - 1)^5 dif z, C: |z| = r > 1.$

  #solution

  $ I
    &= (2 π ii) / 4! at((cos π z)^((4)), z=1) \
    &= (π ii) / 12 at(π^4 cos π z, z=1) \
    &= - π^5 / 12 ii
  $

  (3) $ointc (sin z) / (z - π/2)^2 dif z, C: |z| = 2.$

  #solution

  $ I
    &= (2 π ii) / (1!) at((sin z)', z=π/2) \
    &=0
  $

  (4) $ointc (dif z) / ((z^2 + 1)(z^2 + 4)), C: |z| = 3/2$
  
  #solution

  $ I
    &= ointc 1/3 (1/(z^2 + 1) - 1/(z^2 + 4)) dif z
  $

  $ pm ii in Int(C), pm 2 ii nin Int(C) $

  $ I
    &= 1/3 ointc 1/(z^2 + 1) dif z \
    &= 1/3 1/(2 ii) ointc (1/(z - ii) - 1/(z + ii)) dif z \
    &= 1/(6 ii) (2 π ii - 2π ii) \
    &= 0
  $

  (10) $ointc (3z + 2) / (z^4 - 1) dif z, C: |z - (1 + ii)| = sqrt(2)$

  #solution

  $ 1, ii in Int(C) $

  $ f(z) &:= (3z + 2) / ((z + 1)(z - 1)(z + ii)(z - ii)) \
    I
    &= 2 π ii (Res[f(z), 1] + Res[f(z), ii]) \

    Res[f(z), 1]
    &= lim_(z -> 1) (z - 1) f(z)
  $