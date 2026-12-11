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

= 5 Residues

=== Formula of residues at simple poles

$ Res[f(z), z=z_0] = lim_(z -> z_0) [f(z) (z - z_0)] $

=== Formula of residues at poles of order $n$

$ Res[f(z), z=z_0] = 1 / (n - 1)! lim_(z -> z_0) [f(z) (z - z_0)^n]^((n - 1)) $

=== Formula of residues of reciprocals at simple poles

$ Res[1 / g(z), z=z_0]
  &= lim_(z -> z_0) [1 / g(z) (z - z_0)] \
  &= (lim_(z -> z_0) g(z) / (z - z_0))^(-1) \
  &= g'(z_0)^(-1)
$

#pagebreak()

= Exercise

A1. Find the isolated sigular points of the following functions. Determine their types and the order of poles.

A7. Evaluate the residues of each of the following functions at their isolated singular points except for infinity.

  (1) $1 / (z^3 - z^5)$

  #solution

  $ f(z) = 1 / (z^3 (1 + z) (1 - z)) $

  - $0$ is a pole of order $3$.

    (A) By the formula of residues at high-order poles,
  
    $ Res[f(z), 0]
      &= 1/2! lim_(z -> 0) dd(z^2) [f(z) z^3] \
      &= 1/2 lim_(z -> 0) dd(z^2) 1 / (- z^2 + 1) \
      &= lim_(z -> 0) dd(z) z / (z^2 - 1)^2 \
      &= lim_(z -> 0) ((z^2 - 1)^2 - z dot 2(z^2 - 1) dot 2z) / (z^2 - 1)^4 \
      &= 1
    $

    (B) By Laurent expansion,

    $ f(z)
      &= 1/z^3 dot 1 / (1 - z^2) \
      &= 1/z^3 dot sum_(n=0)^oo z^(2n) \

      α_(-1) &= 1
    $

  - $1$ is a simple pole.

    $ Res[f(z), 1]
      &= lim_(z -> 1) f(z) (z - 1) \
      &= lim_(z -> 1) - 1 / (z^3 (1 + z)) \
      &= - 1/2
    $

  - $-1$ is a simple pole.

    $ Res[f(z), -1]
      &= lim_(z -> 1) f(z) (z + 1) \
      &= lim_(z -> -1) 1 / (z^3 (1 - z)) \
      &= - 1/2
    $

  (4) $(1 - ee^(2z)) / z^4$

  #solution

  $ f(z) = (1 - ee^(2z)) / z^4 $

  #pagebreak()

  $0$ is a pole of order $3$.

  $ f(z)
    &= z^(-4) (1 - sum_(n=0)^oo (2z)^n / n!) \
    &= - z^(-4) sum_(n=1)^oo (2^n / n!) z^n \
    &= - sum_(n=1)^oo (2^n / n!) z^(n-4) \

    Res[f(z), 0]
    &= α_(-1)
    = - 2^3 / 3!
    = - 4/3
  $

  (5) $1 / (sin z)$

  #solution

  $z_k = k π thick (k in ZZ)$ are simple poles.

  $ f(z)
    &= 1 / (sin z) \
    
    Res[f(z), z_k]
    &= lim_(z -> z_k) (z - z_k) / (sin z) \
    &= (lim_(z -> z_k) (sin z) / (z - z_k))^(-1) \
    &= (at(dd(z) sin z, z=z_k))^(-1) \
    &= (cos z_k)^(-1) \
    &= (cos k π)^(-1) \
    &= (-1)^k
  $

A8. Compute the following integrals with the residue theorem.

  (1) $ointc (z dif z) / ((z - 1) (z - 2)^2), C: |z - 2| = 1/2$

  #solution

  - $1 nin Int(C)$.
  - $2 in Int(C)$ is a pole of order $2$.

  $ f(z) &= z / ((z - 1) (z - 2)^2) \
    Res[f(z), 2]
    &= 1/1! lim_(z -> 2) dd(z) (z / (z - 1)) \
    &= lim_(z -> 2) - 1 / (z - 1)^2 \
    &= -1
  $

  $ I
    &= 2 π ii Res[f(z), 2] \
    &= - 2 π ii
  $

  (2) $ointc (dif z) / (1 + z^4), C: x^2 + y^2 = 2x$

  #solution

  $ C: (x - 1)^2 + y^2 &= 1 \
    |z - 1| &= 1 \
  $  

  $ 1 + z^4 &= 0 \
    z_k &= ee^(ii (π/4 + (k π) / 2)) thick (k in [0, 4) inter ZZ) \
  $

  - $z_1, z_2 nin Int(C)$.
  - $z_0, z_3 in Int(C)$ are simple poles.

  $ f(z) &= 1 / (1 + z^4) \
    
    Res[f(z), z_k]
    &= [at((1 + z^4)', z=z_k)]^(-1) \
    &= 1/4 z_k^(-3) \

    I
    &= 2 π ii (Res[f(z), z_0] + Res[f(z), z_3]) \
    &= 2 π ii (1/4 z_0^(-3) + 1/4 z_3^(-3)) \
    &= 1/2 π ii (ee^(- ii 3/4 π) + ee^(ii 3/4 π)) \
    &= 1/2 π ii dot 2 cos (3/4 π) \
    &= - ii sqrt(2)/2 π 

    script(L)
  $

