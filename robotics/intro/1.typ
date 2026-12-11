#import "@preview/cetz:0.4.0": canvas, draw
#import "@preview/cetz-plot:0.1.2": plot
#import "../../typst/plotx.typ": plot-env
#import "../../typst/basic.typ": *
#import "../../typst/plotx.typ"

#set page(margin: 1cm, paper: "a4", numbering: "1")
#set text(lang: "zh", font: "Sarasa Fixed SC")
#show math.equation.where(block: true): el => [
  #block(width: 100%, inset: 0em, [
      #set align(center)
      #el
  ])
]
#set list(marker: ([◦], [•]))

#let ve = math.bold
#let veu(x) = math.bold(math.hat(x))
#let ma = math.bold

#let scr(s, frame) = math.attach(s, tl: frame)
#let ver(v, frame) = math.attach(ve(v), tl: frame)
#let mar(..args) = {
  let pargs = args.pos()
  if pargs.len() == 3 {
    let (m, frame, frame-src) = pargs
    math.attach(ma(m), tl: frame, br: frame-src)
  }
  else if pargs.len() == 2 {
    let (m, frame) = pargs
    math.attach(ma(m), tl: frame)
  }
  else {
    panic("mar requires 2 or 3 arguments")
  }
}

#let de = math.delta

#let Trn = math.op(ma("Trn"))
#let Rot = math.op(ma("Rot"))
#let RPY = math.op(ma("RPY"))
#let Euler = math.op(ma("Euler"))

= 2 机器人位置运动学

== 运动学的矩阵表示

=== 姿态

$ ma(R)
  &= bmat(ve(n), ve(o), ve(a))
  &= bmat(
    n_x, o_x, a_x;
    n_y, o_y, a_y;
    n_z, o_z, a_z
  )
$

位姿要满足约束

$ cases(
    abs(ve(n)) = abs(ve(o)) = abs(ve(a)) = 1,
    ve(n) dot ve(o) = 0,
    ve(o) dot ve(a) = 0,
    ve(a) dot ve(n) = 0
  )
$

或

$ cases(
    abs(ve(n)) = abs(ve(o)) = abs(ve(a)) = 1,
    ve(n) times ve(o) = ve(a)
  )
$

$ cases(
    det(ma(R)) = 1,
    ma(R)^TT = ma(R)^(-1)
  )
$

=== 位置

$ ve(p)
  &= bmat(p_x, p_y, p_z)^TT \
  &= bmat(
    p_x;
    p_y;
    p_z
  )
$

=== 位姿

$ ma(F)
  &= bmat(
    ma(R), ve(p);
    ma(O), 1
  ) \
  &= bmat(
    n_x, o_x, a_x, p_x;
    n_y, o_y, a_y, p_y;
    n_z, o_z, a_z, p_z;
    0, 0, 0, 1
  )
$

== 变换的表示

=== 平移变换


$ Trn(d_x, d_y, d_z)
  &= Trn(ve(d)) \
  &= bmat(
    ma(I), ve(d);
    ma(O), 1
  ) \
  &= bmat(
    1, 0, 0, d_x;
    0, 1, 0, d_y;
    0, 0, 1, d_z;
    0, 0, 0, 1
  )
$

=== 旋转


$ Rot(x, θ)
  = bmat(
    1, 0, 0, 0;
    0, C θ, - S θ, 0;
    0, S θ, C θ, 0;
    0, 0, 0, 1
  )
$

$ Rot(y, θ)
  = bmat(
    C θ, 0, S θ, 0;
    0, 1, 0, 0;
    - S θ, 0, C θ, 0;
    0, 0, 0, 1
  )
$

$ Rot(z, θ)
  = bmat(
    C θ, - S θ, 0, 0;
    S θ, C θ, 0, 0;
    0, 0, 1, 0;
    0, 0, 0, 1
  )
$

=== 齐次坐标的意义

- 变换

  $ ver(p, B) = mar(T, B, A) ver(p, A) $

- 运动算子
  
  $ ve(p) &= ver(p, A) \
    ve(p)' &= ver(p, B) \
    ve(p)' &= mar(B, A, T) ve(p)
  $

- 相对位姿

  $ mar(T, B, A) = bmat(
      mar(R, B, A), ver(p, A)_B;
      ma(O), 1
    )
  $

=== 变换的复合

$ mar(T, C, B) mar(T, B, A) = mar(T, C, A) $

- 相对于世界（固定坐标系）的变换

  $ mar(F, U', A) = mar(T, U, U') mar(F, U', A) $

- 相对于自身（运动坐标系）的变换

  $ mar(F, U, B) = mar(F, U, A) mar(T, A, B) $

=== 变换的逆

$ Trn(ve(d))^(-1)
  = Trn(- ve(d))
$

$ Rot_l (l, θ)^(-1)
  &= Rot_l (l, - θ) \
  &= Rot_l (l, θ)^TT
$

$ ma(T)^(-1)
  &= bmat(
    ma(R), ve(p);
    ma(O), 1
  )^(-1) \
  &= (Trn(ve(p)) Rot(ma(R)))^(-1) \
  &= Rot(ma(R))^(-1) Trn(ve(p))^(-1) \
  &= Rot(ma(R))^TT Trn(- ve(p)) \
  &= bmat(
    ma(R)^TT, ve(0);
    ma(O), 1
  ) bmat(
    ma(I), - ve(p);
    ma(O), 1
  ) \
  &= bmat(
    ma(R)^TT, - ma(R)^TT ve(p);
    ma(O), 1
  )
$

== 姿态的运动学

=== RPY 角

先滚动（绕 $a$ 轴旋转 $ϕ_a$），再俯仰（绕 $o$ 轴旋转 $ϕ_o$），最后偏航（绕 $n$ 轴旋转 $ϕ_n$）

$ RPY(ϕ_a, ϕ_o, ϕ_n)
  &= Rot(a, ϕ_a) Rot(o, ϕ_o) Rot(n, ϕ_n) \
  &= bmat(
    C ϕ_n C ϕ_o, C ϕ_n S ϕ_o S ϕ_a - S ϕ_n C ϕ_a, C ϕ_n S ϕ_o C ϕ_a + S ϕ_n S ϕ_a, 0;
    S ϕ_n C ϕ_o, S ϕ_n S ϕ_o S ϕ_a + C ϕ_n C ϕ_a, S ϕ_n S ϕ_o C ϕ_a - C ϕ_n S ϕ_a, 0;
    - S ϕ_o, C ϕ_o S ϕ_a, C ϕ_o C ϕ_a, 0;
    0, 0, 0, 1
  )
$

=== 欧拉角

先绕 $a$ 轴旋转 $ϕ$，再绕 $o$ 轴旋转 $θ$，最后绕 $a$ 轴旋转 $ψ$

$ Euler(ϕ, θ, ψ)
  &= Rot(a, ϕ) Rot(o, θ) Rot(a, ψ) \
  &= bmat(
    C ϕ C θ C ψ - S ϕ S ψ, - C ϕ C θ S ψ - S ϕ C ψ, C ϕ S θ, 0;
    S ϕ C θ C ψ + C ϕ S ψ, - S ϕ C θ S ψ + C ϕ C ψ, S ϕ S θ, 0;
    - S θ C ψ, S θ S ψ, C θ, 0;
    0, 0, 0, 1
  )
$

== D-H 表示

=== D-H 变换矩阵

$ mar(T, U, n+1) 
  &= mar(T, U, n) mar(T, n, n+1) \

  mar(T, U, n+1)
  &= mar(T, U, 1) product_(i=1)^n mar(T, i, i+1)
$

记变换矩阵

$ ma(A)_1 &= mar(T, U, 1) \
  ma(A)_(n+1) &= mar(T, n, n+1)
$

则

$ mar(T, U, n) = product_(i=1)^n ma(A)_i $

$ ma(A)_(n+1)
  &= mar(T, n, n+1) \
  &= Rot(z, θ_(n+1)) Trn(0, 0, d_(n+1)) Trn(a_(n+1), 0, 0) Rot(x, α_(n+1)) \
  &= bmat(
    C θ_(n+1), - S θ_(n+1) C α_(n+1), S θ_(n+1) S α_(n+1), a_(n+1) C θ_(n+1); 
    S θ_(n+1), C θ_(n+1) C α_(n+1), - C θ_(n+1) S α_(n+1), a_(n+1) S θ_(n+1); 
    0, S α_(n+1), C α_(n+1), d_(n+1); 
    0, 0, 0, 1
  )
$

=== D-H 参数表

#align(center, table(
  columns: 5,

  "#", $θ$, $d$, $a$, $α$,
  "0-1", [], [], [], [],
  "1-2", [], [], [], [],
  math.dots, [], [], [], [],
  "n-(n+1)", [], [], [], []
))

#pagebreak()

= 3 微分运动和速度

== 微分关系

- 微分运动关系

  $ bmat(dif x_i) &= [pp(x_i, q_j)] bmat(dif q_i) \
    dif ve(x) &= ma(J(θ)) dif ve(θ) \
    ma(D) &= ma(J) ma(D)_θ
  $

  其中 $ma(D)$ 是机器人手（任务）微分运动
  
  $ ma(D) = bmat(dif x, dif y, dif z, de x, de y, de z)^TT $ 
  
  $ma(D)_θ$ 是关节微分运动

  $ ma(D)_θ = bmat(dif θ_1, dif θ_2, dif θ_3, dif θ_4, dif θ_5, dif θ_6)^TT $
  
  $ma(J)$ 是雅可比矩阵

- 微分运动关系逆向求解

  $ ma(D)_θ = ma(J)^(-1) ma(D) $

- 速度关系

  微分运动关系两边同时除以 $dif t$ 可以得到

  $ (dif ve(x)) / (dif t) &= ma(J) (dif ve(θ)) / (dif t) \
    dot(ve(x)) &= ma(J) dot(ve(θ))
  $

== 微分运动

=== 微分平移

$ Trn(ve(d)) = Trn(dif ve(p)) = Trn(dif x, dif y, dif z) $

=== 微分旋转

- 绕坐标轴微分旋转

  忽略高阶无穷小量，令 $cases(C de x = 1, S de x = de x)$，那么

  $ Rot(x, de x) = bmat(
      1, 0, 0, 0;
      0, 1, - de x, 0;
      0, de x, 1, 0;
      0, 0, 0, 1
    )
  $

  $ Rot(y, de y) = bmat(
      1, 0, de y, 0;
      0, 1, 0, 0;
      - de y, 0, 1, 0;
      0, 0, 0, 1
    )
  $

  $ Rot(z, de z) = bmat(
      1, - de z, 0, 0;
      de z, 1, 0, 0;
      0, 0, 1, 0;
      0, 0, 0, 1
    )
  $

- 微分旋转的复合

  是交换的

  $ Rot(x, de x) Rot(y, de y) Rot(z, de z)
    &= bmat(
      1, - de z, de y, 0;
      de z, 1, - de x, 0;
      - de y, de x, 1, 0;
      0, 0, 0, 1
    )
  $

- 绕一般轴 $veu(k)$ 微分旋转

  由于微分旋转交换，绕一般轴的旋转和绕 $3$ 个坐标轴旋转的复合是等价的

  $ Exists(de x, de y, de z) Rot(k, dif θ) = Rot(x, de x) Rot(y, de y) Rot(z, de z) $

=== 微分变换

$ ma(T)' = ma(T) + dif ma(T) &= Trn(ve(d)) Rot(k, dif θ) ma(T) \
  dif ma(T) &= Trn(ve(d)) Rot(k, dif θ) ma(T) - ma(T) \
  &= [Trn(ve(d)) Rot(k, dif θ) - ma(I)] ma(T) \
$

令微分算子

$ ma(Δ)
  &:= Trn(ve(d)) Rot(k, dif θ) - ma(I) \
  &= bmat(
    0, - de z, de y, dif x;
    de z, 0, - de x, dif y;
    - de y, de x, 0, dif z;
    0, 0, 0, 0
  )
$

那么

$ dif ma(T) &= ma(Δ) ma(T) \
  ma(Δ) &= dif ma(T) ma(T)^(-1) \
  ma(T)' = ma(T) + dif ma(T) &= [ma(I) + ma(Δ)] ma(T)
$

=== 坐标系间的微分变换

$ dif ma(T)
  &= ma(Δ) ma(T) \
  &= ma(T) mar(Δ, T) \

  mar(Δ, T)
  &= ma(T)^(-1) ma(Δ) ma(T) \
  &= bmat(
    0, - scr(de z, T), scr(de y, T), scr(dif x, T);
    scr(de z, T), 0, - scr(de x, T), scr(dif y, T);
    - scr(de y, T), scr(de x, T), 0, scr(dif z, T);
    0, 0, 0, 0
  ) \

  scr(de x, T) &= ve(n) dot ve(de) \
  scr(de y, T) &= ve(o) dot ve(de) \
  scr(de z, T) &= ve(a) dot ve(de) \
  scr(dif x, T) &= ve(n) dot (ve(de) times ve(p) + ve(d)) \
  scr(dif y, T) &= ve(o) dot (ve(de) times ve(p) + ve(d)) \
  scr(dif z, T) &= ve(a) dot (ve(de) times ve(p) + ve(d)) \
$

#pagebreak()

= 4 动力学分析和力

== 拉格朗日力学

=== 拉格朗日函数

$ L = K - P $

其中，$K$ 是系统动能，$P$ 是系统势能

=== 拉格朗日力学方程

$ Q_i = pp(t) (pp(L, dot(θ_i))) - pp(L, θ_i) $

或

$ dcases(
    F_i &= pp(t) (pp(L, dot(x_i))) - pp(L, x_i),
    T_i &= pp(t) (pp(L, dot(θ_i))) - pp(L, θ_i)
  )
$

== 静力学分析

$ de W
  = mar(F, H)^TT mar(D, H)
  = ma(F)^TT ma(D)
$

其中，$ver(F, H)$ 是作用在机器人手上的力和力矩

$ ver(F, H) = bmat(f_x, f_y, f_z, m_x, m_y, m_z)^TT $

$ve(F)$ 是关节处的力和力矩

$ ma(F) = bmat(T_1, T_2, T_3, T_4, T_5, T_6)^TT $

== 坐标系间力和力矩的变换

$ mar(D, H) &= mar(J, H) ma(D) \
  mar(F, H)^TT mar(D, H) &= ma(F)^TT ma(D) = de W \
  mar(F, H)^TT mar(J, H) ma(D) &= ma(F)^TT ma(D) \
  mar(F, H)^TT mar(J, H) &= ma(F)^TT \
  ma(F) &= mar(J, H)^TT mar(F, H)
$

#pagebreak()

= 5 轨迹规划

== 关节空间的轨迹规划

=== 三次多项式轨迹规划

$ cases(
    θ(t) = c_0 + c_1 t + c_2 t^2 + c_3 t^3,
    θ(t_i) = θ_i,
    θ(t_f) = θ_f,
    dot(θ)(t_i) = 0,
    dot(θ)(t_f) = 0
  )
$

=== 五次多项式轨迹规划

$ cases(
    θ(t) = c_0 + c_1 t + c_2 t^2 + c_3 t^3 + c_4 t^4 + c_5 t^5,
    θ(t_i) = θ_i,
    θ(t_f) = θ_f,
    dot(θ)(t_i) = 0,
    dot(θ)(t_f) = 0,
    ddot(θ)(t_i) = ddot(θ)_i,
    ddot(θ)(t_f) = ddot(θ)_f
  )
$

=== 抛物线过渡的线性运动轨迹

图像

#{
  align(center, canvas({
    let tb = 2.0
    let Δtb = tb
    let Δtm = 3.0
    let tm = Δtb + Δtm * 0.5
    let te = Δtb + Δtm
    let tf = Δtb * 2 + Δtm

    let θi = 0.5
    let α = 1.0
    let θ-begin(t) = θi + 1/2 * α * calc.pow(t, 2)
    let θb = θ-begin(tb)
    let ωb = α * Δtb
    let θ-mid(t) = θb + ωb * (t - tb)
    let θm = θ-mid(tm)
    let θf = θm * 2
    let θ-end(t) = θf - θ-begin(tf - t)

    plot.plot(
      size: (5, 2.5),
      x-tick-step: none,
      y-tick-step: none,
      x-label: $t$,
      y-label: $θ$,
      y-min: 0,
      y-max: θi + θf,
      x-min: 0,
      x-max: tf,
      axis-style: "school-book",
      {
        plot.add(θ-begin, domain: (0, tb))
        plot.add(θ-mid, domain: (tb, te))
        plot.add(θ-end, domain: (te, tf))
      }
    )
  }))
}

抛物线段轨迹

$ cases(
    θ(t) = c_0 + c_1 t + 1/2 c_2 t^2,
    θ(0) = θ_i,
    dot(θ)(0) = 0,
    ddot(θ)(t) = ddot(θ)
  )
$

解得

$ cases(
    c_0 = θ_i,
    c_1 = 0,
    c_2 = ddot(θ)
  )
$

以线性段速度恒为 $ω$ 为约束

$ cases(
    θ_A = θ_i + 1/2 ddot(θ) t_b^2,
    dot(θ)_A = ddot(θ) t_b = ω,
    θ_B = θ_A + ω (t_f - 2 t_b),
    dot(θ)_B = ω,
    θ_f = θ_B + θ_A - θ_i,
    dot(θ)_f = 0
  )
$

解得加速段时间

$ t_b = (θ_i - θ_f + ω t_f) / ω $

要保证线性段存在，那么

$ t_b &< t_f / 2 \
  ω &< (2(θ_f - θ_i)) / t_f
$

=== 直角坐标空间的轨迹规划

将路径分段，每个中间点解逆运动学方程得到关节量