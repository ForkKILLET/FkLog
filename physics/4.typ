#import "@preview/cetz:0.4.0": canvas, draw
#import "@preview/cetz-plot:0.1.2": plot
#import "../typst/plotx.typ": plot-env
#import "../typst/vec.typ" as vec
#import "../typst/basic.typ": angleof, Proj, dd, De, int, oint, dcases, at

#set page(margin: 1cm, paper: "a4", numbering: "1")
#set text(font: "Sarasa Mono SC", lang: "zh")
#show math.equation.where(block: true): el => [
  #block(width: 100%, inset: 0em, [
      #set align(center)
      #el
  ])
]

= 4 相对论基础

=== 洛伦兹变换

- 设 $K'$ 系相对于 $K$ 系的速度是 $u$.

- 因为相对性原理，洛伦兹变换应是线性的：

  $ mat(x'; t') = mat(A, B; C,  D) mat(x; t) $

  其中 $mat(x; t)$ 是 $K$ 系中的时空坐标，$mat(x'; t')$ 是 $K'$ 系中的时空坐标，$L(u) = mat(A, B; C, D)$ 是洛伦兹变换，参数 $A, B, C, D$ 只和 $u$ 有关.


- 考虑 $K'$ 系的原点，对 $K$ 系来说这点应该以速度 $u$ 匀速直线运动：

  $ mat(0; t') &= mat(A, B; C, D) mat(u t; t) \
    A u t + B t &= 0 \
    B &= - A u \
    x' &= A (x - u t).
  $

- 考虑光速不变，$K$ 系中正向运动的光在 $K'$ 系中也应为光速：

  $ mat(c t'; t') &= mat(A, - A u; C, D) mat(c t; t) \
    c t' &= A (c - u) t \
    t' &= (D + C c) t \
    (A (c - u)) / (D + C c) &= c \
  $

- 再考虑反向光速不变，得到：

  $ (A (- c - u)) / (D - C c) &= - c $

  和正向的结果联立：

  $ cases(
      A c - A u &= C c^2 + D c,
      A c + A u &= - C c^2 + D c
    )
  $

  $ D &= A \
    C &= - (A u) / c^2 \
    L(u) &= A mat(1, - u; - u / c^2, 1)
  $

- 最后考虑逆变换的对称性：

  $ L^(-1)(u) &= L(- u) \
    1/(A (1 - u^2 / c^2)) mat(1, u; u / c^2, 1) &= A mat(1, u; u / c^2, 1) \
    A &= 1 / sqrt(1 - u^2 / c^2) := γ quad (A > 0)
  $

- 因此洛伦兹变换为：

  $ L(u) &= γ mat(1, -u; - u / c^2, 1) $

  洛伦兹逆变换为：

  $ L^(-1)(u) &= γ mat(1, u; u / c^2, 1) $

- 洛伦兹变换的时空坐标变换关系为：

  $ x' &= γ (x - u t) \
    t' &= γ (t - u / c^2 x)
  $

- 速度变换关系为：

  $ v' &= dd(x', t') \
    &= dd(x', t) slash dd(t', t) \
    &= (γ (dd(x, t) - u)) / (γ (1 - u / c^2 dd(x, t))) \
    &= (v - u) / (1 - (u v) / c^2)
  $

  与 $u$ 正交方向的速度变换关系为：

  $ v_perp' &= dd(x_perp', t') \
    &= dd(x_perp, t') \
    &= dd(x_perp, t) slash dd(t', t) \
    &= v_perp / (γ (1 - (u v) / c^2))
  $

- 长度变换关系为（尺缩）：

  测量长度时，要在 $K$ 中同时测物体两端的位置，即

  $ De t
    &= De [γ(t' + u / c^2 x')] \
    &= γ (De t' + u / c^2 De x') \
    &= 0 \

    De t' &= - 1 / γ u / c^2 De x' \

    De x
    &= De [γ (x' + u t')] \
    &= γ (De x' + u De t') \
    &= γ (1 - u^2 / c^2) De x' \
    &= 1 / γ De x' \
    &< De x'
  $

  显然，与 $u$ 正交方向的长度不变：

  $ De x_perp = De x'_perp $

- 时间变换关系为（钟慢）：

  测量时间间隔时，要在 $K'$ 中的同一位置测量，即

  $ De x' &= 0 \

    De t
    &= De [γ (t' + u / c^2 x')] \
    &= γ (De t' + u / c^2 De x') \
    &= γ De t' \
    &> De t'
  $

=== 相对论力学

- 动量

  令相对论效应下动量表达式形式不变，可推出

  $ p &= m v = γ m_0 v $

  其中 $m_0$ 是静质量，$m = γ m_0$ 是相对论质量（动质量）.

- 力

  $ F &= dd(p, t) = dd(t) (m v) $

- 能量与质量

  由动能的定义出发，将动能微分用速度与动量微分表示：

  $ dif E_"k" 
    &= F dif x \
    &= dd((m v), t) dd(x, t) dif t \
    &= v dif (m v)
  $

  由动质量和静质量关系，将动量微分用质量微分表示：

  $ m &= 1 / sqrt(1 - v^2 / c^2) m_0 \

    m^2 (c^2 - v^2) &= c^2 m_0^2 \

    (m v)^2 &= c^2 (m^2 - m_0^2) \

    2 m v dif (m v) &= 2 m c^2 dif m \
    dif (m v) &= c^2 / v dif m
  $

  现在可以用质量微分表示动能微分：
  
  $ dif E_"k" &= c^2 dif m $

  积分得到动能表达式：

  $ E_"k"
    &= int_0^(E_"k") dif E_"k" \
    &= int_(m_0)^(m) c^2 dif m \
    &= m c^2 - m_0 c^2 \
    &= (γ - 1) m_0 c^2
  $

  其中， $E_0 = m_0 c^2$ 是静能，则 $E = m c^2 = E_0 + E_"k"$ 就是物体运动时的总能量.

- 动量与能量

  $ E^2 &= m^2 c^4 \
    &= (γ m_0)^2 c^4 \
    &= m_0^2 / (1 - v^2 / c^2) c^4 \

    m^2c^4 (1 - v^2 / c^2) &= m_0^2 c^4 \
    m^2 c^4 - m^2 v^2 c^2 &= m_0^2 c^4 \
    E^2 &= (p c)^2 + E_0^2
  $

- 光子的动量与能量

  光子静质量为 $0$，所以

  $ E &= c p \
    p &= E / c = (h ν) / c &= h / λ
  $