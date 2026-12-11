#import "../typst/vec.typ" as vec
#import "../typst/basic.typ": *
#import "@preview/cetz:0.4.0": canvas, draw
#import "@preview/cetz-plot:0.1.2": plot
#import "../typst/plotx.typ" as plotx

#set page(margin: 1cm, paper: "a4", numbering: "1")
#set text(font: "Sarasa Mono SC", lang: "zh")
#show math.equation.where(block: true): el => [
  #block(width: 100%, inset: 0em, [
      #set align(center)
      #el
  ])
]

#let solu = [*解：*]
#let proof = [*证明：*]

= 第九章 电磁感应 电磁场理论 作业

- 9-4. 在长直导线旁有一导体线框，两者在同一平面内，线框中 $c d$ 段可以自由滑动，如习题 9-4 图所示。设导线中的电流 $I = I_0 e^(-λ t)$，开始时，导线 $c d$ 在线框的最左端，以速度 $v$ 向右匀速滑动。试求线框中的感应电动势。（忽略线框中的感应电流对磁场的影响）

  #align(center, image("./images/9-ex-4.png", width: 35%))

  #solu

  长直导线在距导线为 $y$ 处产生的磁感应强度为

  $ B = μ_0 I / (2 pi y) $

  设滑动杆 $c d$ 到线框左边的距离为 $x$，则 $x = v t$。穿过线框的磁通量为

  $ Φ
    &= int_a^(a + b) B x dif y \
    &= int_a^(a + b) μ_0 I / (2 pi y) x dif y \
    &= μ_0 I x / (2 pi) ln((a + b) / a)
  $

  感应电动势为

  $ ε
    &= - dd(Φ, t) \
    &= - μ_0 / (2 pi) ln((a + b) / a) dd(I x, t)
  $

  又

  $ I = I_0 e^(-λ t), quad x = v t $

  所以

  $ dd(I x, t)
    &= dd(t) (I_0 e^(-λ t) v t) \
    &= I_0 v e^(-λ t) (1 - λ t)
  $

  因此

  $ ε = μ_0 I_0 v / (2 pi) e^(-λ t) (λ t - 1) ln((a + b) / a) $

  上式为按所选磁通正方向得到的代数值；其符号表示感应电动势的方向。

- 9-5. $P M$ 和 $M N$ 两段导线，其长均为 $10 "cm"$，在 $M$ 处相接成 $30 degree$ 角，若使导线在均匀磁场中以速度 $v = 15 "m/s"$ 运动，方向如图所示，磁场方向垂直纸面向内，磁感应强度为 $B = 25 times 10^(-2) "T"$，问 $P, N$ 两端之间的电势差为多少？哪一端电势高？

  #align(center, image("./images/9-ex-5.png", width: 35%))

  #solu

  导线运动时，单位正电荷受到的磁场力为

  $ ve(v) times ve(B) $

  图中 $ve(v)$ 向上，$ve(B)$ 垂直纸面向内，所以 $ve(v) times ve(B)$ 向左。沿导线从 $P$ 到 $N$ 计算动生电动势：

  $ ε_(P N) = integral_P^N (ve(v) times ve(B)) dot dif ve(l) $

  设每段导线长度为 $L = 0.10 "m"$。在 $P M$ 段，$dif ve(l)$ 向右，与 $ve(v) times ve(B)$ 反向；在 $M N$ 段，$dif ve(l)$ 与水平线夹角为 $30 degree$，其水平分量向右。因此

  $ ε_(P N)
    = - B v L - B v L cos 30 degree
    = - B v L (1 + cos 30 degree)
  $

  代入数据，

  $ ε_(P N)
    = - 0.25 dot 15 dot 0.10 dot (1 + cos 30 degree)
    approx -0.70 "V"
  $

  因此

  $ V_N - V_P = -0.70 "V" $

  即 $P$ 端电势比 $N$ 端高，电势差大小为 $0.70 "V"$。

- 9-22. 将金属薄片弯成如图所示形状的器件，两侧是半径为 $a$ 的圆柱，中间是边长为 $l$，间隔为 $d$ 的两正方形的平面，且 $l >> a, a >> d$。试求该器件的自感系数。

  #align(center, image("./images/9-ex-22.png", width: 35%))

  #solu

  因 $l >> a, a >> d$，可忽略边缘效应和两侧圆柱部分的影响，主要磁场集中在两平行正方形平面之间。

  电流在宽为 $l$ 的金属薄片上近似均匀分布，面电流密度为

  $ K = I / l $

  两平行电流方向相反，在两平面之间的磁场近似为

  $ B = μ_0 K = μ_0 I / l $

  平面之间的磁场体积为

  $ V = l^2 d $

  磁场能量为

  $ W_m
    = B^2 / (2 μ_0) l^2 d
    = (μ_0^2 I^2 / l^2) / (2 μ_0) l^2 d
    = 1 / 2 μ_0 d I^2
  $

  由

  $ W_m = 1 / 2 L I^2 $

  得该器件的自感系数为

  $ L = μ_0 d $

- 9-27. 一根长直导线，载有电流 $I$，已知电流均匀分布在导线的圆形横截面上。试证：单位长度导线内所储存的磁能为 $μ_0 I^2 / (16 pi)$。

  #proof

  设导线半径为 $R$。在导线内部距轴线为 $r$ 处，由安培环路定理，

  $ B dot 2 pi r = μ_0 I r^2 / R^2 $

  所以

  $ B = μ_0 I r / (2 pi R^2) $

  磁场能量密度为

  $ w_m = B^2 / (2 μ_0) $

  取单位长度导线内半径为 $r$、厚为 $dif r$ 的圆柱壳，其体积为 $2 pi r dif r$。单位长度导线内磁能为

  $ W_m'
    &= int_0^R B^2 / (2 μ_0) 2 pi r dif r \
    &= int_0^R (μ_0^2 I^2 r^2) / (4 pi^2 R^4) dot 1 / (2 μ_0) dot 2 pi r dif r \
    &= μ_0 I^2 / (4 pi R^4) int_0^R r^3 dif r \
    &= μ_0 I^2 / (4 pi R^4) dot R^4 / 4 \
    &= μ_0 I^2 / (16 pi)
  $

  得证。

- 9-29. 一同轴电缆，由半径为 $a$ 的导体圆柱芯线及内、外半径分别为 $b$ 和 $c$ 的同轴导体圆筒组成，如图所示。筒与柱间有相对磁导率为 $μ_r$ 的磁介质，导体圆柱和圆筒的磁导率近似为 $μ_0$。电缆工作时，电流由圆柱流入，沿圆筒流回，而且在导体横截面上电流是均匀分布的。试求一段长为 $l$ 的电缆所储存的磁场能量，并由此计算电缆单位长度的自感。

  #align(center, image("./images/9-ex-29.png", width: 35%))

  #solu

  由对称性，磁场沿圆周方向。分区域计算磁能。

  (1) 内导体中 $0 < r < a$：

  $ B = μ_0 I r / (2 pi a^2) $

  因而

  $ W_1
    &= int_0^a B^2 / (2 μ_0) 2 pi r l dif r \
    &= μ_0 I^2 l / (16 pi)
  $

  (2) 两导体之间 $a < r < b$。此处磁介质磁导率为 $μ = μ_0 μ_r$，且

  $ B = μ I / (2 pi r) $

  所以

  $ W_2
    &= int_a^b B^2 / (2 μ) 2 pi r l dif r \
    &= μ I^2 l / (4 pi) ln(b / a) \
    &= μ_0 μ_r I^2 l / (4 pi) ln(b / a)
  $

  (3) 外导体中 $b < r < c$。安培环路包围的净电流为

  $ I_"enc" = I - I (r^2 - b^2) / (c^2 - b^2)
    = I (c^2 - r^2) / (c^2 - b^2)
  $

  因而

  $ B = μ_0 I (c^2 - r^2) / (2 pi r (c^2 - b^2)) $

  外导体内磁能为

  $ W_3
    &= int_b^c B^2 / (2 μ_0) 2 pi r l dif r \
    &= μ_0 I^2 l / (4 pi (c^2 - b^2)^2)
      int_b^c (c^2 - r^2)^2 / r dif r
  $

  其中

  $ int_b^c (c^2 - r^2)^2 / r dif r
    = c^4 ln(c / b) - 3 / 4 c^4 + c^2 b^2 - 1 / 4 b^4
  $

  电缆外部 $r > c$ 包围净电流为零，磁场为零，故无外部磁能。

  因此长为 $l$ 的电缆储存的总磁能为

  $ W_m
    &= μ_0 I^2 l / (16 pi)
      + μ_0 μ_r I^2 l / (4 pi) ln(b / a) \
    &quad + μ_0 I^2 l / (4 pi (c^2 - b^2)^2)
      [c^4 ln(c / b) - 3 / 4 c^4 + c^2 b^2 - 1 / 4 b^4]
  $

  由

  $ W_m = 1 / 2 L I^2 $

  得长度为 $l$ 的电缆自感为

  $ L
    &= μ_0 l / (8 pi)
      + μ_0 μ_r l / (2 pi) ln(b / a) \
    &quad + μ_0 l / (2 pi (c^2 - b^2)^2)
      [c^4 ln(c / b) - 3 / 4 c^4 + c^2 b^2 - 1 / 4 b^4]
  $

  所以单位长度的自感为

  $ L'
    &= μ_0 / (8 pi)
      + μ_0 μ_r / (2 pi) ln(b / a) \
    &quad + μ_0 / (2 pi (c^2 - b^2)^2)
      [c^4 ln(c / b) - 3 / 4 c^4 + c^2 b^2 - 1 / 4 b^4]
  $
