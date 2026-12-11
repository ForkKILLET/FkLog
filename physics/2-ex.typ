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

= 第二章 运动的守恒量和守恒定律

- 2-4. 一颗子弹从枪口飞出的速度是 $300 "m/s"$，在枪管内子弹所受合力的大小由下式给出：

  $ F = 400 - (4 times 10^5) / 3 t $

  其中 $F$ 以 $"N"$ 为单位，$t$ 以 $"s"$ 为单位。

  (1) 画出 $F dash t$ 图；(2) 计算子弹行经枪管长度所花费的时间，假定子弹到枪口时所受的力变为零；(3) 求该力冲量的大小；(4) 求子弹的质量。

  #solu

  (1)

  $ F = 400 - (4 times 10^5) / 3 t $

  #{
    let T = 0.003
    let force(t) = 400 - (4 * calc.pow(10, 5)) / 3 * t

    align(center, canvas({
      plot.plot(
        size: (6, 3.2),
        x-min: 0,
        x-max: 0.0034,
        y-min: 0,
        y-max: 430,
        x-tick-step: none,
        y-tick-step: none,
        x-label: $t slash "s"$,
        y-label: $F slash "N"$,
        axis-style: "school-book",
        name: "plot",
        {
          let zero(t) = 0
          plot.add(force, domain: (0, T), style: (stroke: blue + 1pt))
          plot.add(((0, 400), (T, 0)), style: (stroke: blue + 1pt))
          plotx.add-point((0, 400), color: black)
          plotx.add-point((T, 0), color: black)
          plot.add-anchor("f0", (0, 400))
          plot.add-anchor("t0", (T, 0))
          plot.add-anchor("area", (0.0011, 125))
        }
      )

      draw.content("plot.f0", [$400$], anchor: "east", padding: 0.12)
      draw.content("plot.t0", [$3.0 times 10^(-3)$], anchor: "north", padding: 0.12)
    }))
  }

  (2) 子弹行经枪管长度所花费的时间就是力减小到零所用的时间，所以

  $ De t = 3.0 times 10^(-3) "s" $

  (3) 冲量等于 $F dash t$ 图线下的面积。此处面积为三角形面积，因此

  $ I = 1 / 2 dot 400 dot (3.0 times 10^(-3)) = 0.60 "N" dot "s" $

  (4) 设子弹在枪管内由静止开始运动，则由动量定理，

  $ I = De p = m v - 0 $

  所以

  $ m = I / v = 0.60 / 300 = 2.0 times 10^(-3) "kg" $

- 2-5. 水力采煤是用高压水枪喷出的强力水柱冲击煤层，如习题 2-5 图所示。设水柱直径 $D = 30 "mm"$，水速 $v = 56 "m/s"$，水柱垂直射在煤层表面上，冲击煤层后的速度为零，求水柱对煤的平均冲力。

  #solu

  水的密度取

  $ ρ = 1.0 times 10^3 "kg/m"^3 $

  水柱的横截面积为

  $ A = pi D^2 / 4 $

  在时间 $De t$ 内射到煤层上的水的质量为

  $ De m = ρ A v De t $

  水柱冲击煤层后速度变为零，所以这部分水的动量变化量大小为

  $ |De p| = De m v = ρ A v^2 De t $

  因此煤层对水柱的平均作用力大小为

  $ F
    &= (|De p|) / (De t) = ρ A v^2 = ρ pi D^2 / 4 v^2 \
    &= 1.0 times 10^3 dot pi (3.0 times 10^(-2))^2 / 4 dot 56^2 \
    &= 2.22 times 10^3 "N"
  $

  根据牛顿第三定律，水柱对煤的平均冲力大小也为

  $ F = 2.22 times 10^3 "N" $

  方向沿水柱射向煤层的方向。

- 2-16. 一质量为 $m$ 的陨石从距地面高 $h$ 处，由静止开始落向地面。设地球半径为 $R$，引力常量为 $G$，地球质量为 $m_E$，忽略空气阻力。求：(1) 陨石下落过程中，万有引力做的功是多少？(2) 陨石落地的速度。

  #solu

  (1) 设陨石到地心的距离为 $r$。陨石开始下落时

  $ r_1 = R + h $

  落到地面时

  $ r_2 = R $

  万有引力大小为

  $ F = (G m_E m) / r^2 $

  引力方向与陨石位移方向相同，因此万有引力做功为

  $ W &= int_(R + h)^R ve(F) dot dif ve(r) \
    &= int_(R + h)^R - (G m_E m) / r^2 dif r \
    &= G m_E m (1 / R - 1 / (R + h)) \
  $

  即

  $ W = (G m_E m h) / (R (R + h)) $

  (2) 由动能定理，陨石从静止开始下落，

  $ W = 1 / 2 m v^2 - 0 $

  所以

  $ v = sqrt((2 W) / m)
    = sqrt(2 G m_E (1 / R - 1 / (R + h)))
  $

  即

  $ v = sqrt((2 G m_E h) / (R (R + h))) $

- 2-20. 小球的质量为 $m$，沿着光滑的弯曲轨道滑下，轨道的形状如习题 2-20 图所示。

  (1) 要使小球沿圆形轨道运动一周而不脱离轨道，问小球至少应从多高的地方滑下？

  (2) 小球在圆圈的最高点 $A$ 受到哪几个力的作用？

  (3) 如果小球由 $H = 2 R$ 的高处滑下，小球的运动将如何？

  #align(center, image("./images/2-ex-20.png", width: 35%))

  #solu

  (1) 取圆形轨道最低点所在水平面为重力势能零点。在点 $A$，小球受重力和轨道支持力，二者均指向圆心。

  设小球在 $A$ 点速度为 $v_A$，则

  $ m g + F_"N" = m v_A^2 / R $

  要刚好不脱离轨道，应有 $F_"N" = 0$，于是

  $ v_A^2 = g R $

  由机械能守恒，

  $ m g H = m g dot 2 R + 1 / 2 m v_A^2 $

  代入 $v_A^2 = g R$，得

  $ H = 2 R + v_A^2 / (2 g) = 2 R + R / 2 = 5 R / 2 $

  因此小球至少应从

  $ H_min = 5/2 R $

  的高度处滑下。

  (2) 同 (1) 问，小球在点 $A$ 一定受到重力 $m g$，可能受到轨道对它的支持力 $F_"N"$，二者均指向圆心。若小球刚好能通过最高点，则 $F_"N" = 0$；若速度更大，则 $F_"N" > 0$。

  (3) 由 (1) 得，$2 R < H_min = 5/2 R$，所以小球不能沿圆形轨道运动一周。

  设小球在圆轨道上从最低点起转过角 $theta$ 时脱离轨道。此处高度为

  $ y = R (1 - cos theta) $

  由机械能守恒，

  $ v^2 = 2 g (H - y) = 2 g R (1 + cos theta) $

  沿指向圆心方向列方程，

  $ F_"N" - m g cos theta = m v^2 / R $

  脱离轨道时 $F_"N" = 0$，因此

  $ - g cos theta = v^2 / R $

  代入 $v^2$，得

  $ - g cos theta = 2 g (1 + cos theta) $

  所以

  $ cos theta = - 2 / 3 $

  脱离点高度为

  $ y = R (1 - cos theta) = 5/3 R > R $

  因此小球将沿圆轨道上升到离最低点高度为 $5/3 R$ 处脱离轨道，随后作斜抛运动。

- 2-21. 一弹簧，原长为 $l_0$，劲度系数为 $k$，上端固定，下端挂一质量为 $m$ 的物体，先用手托住，使弹簧不伸长。

  (1) 如将物体托住慢慢放下，达到静止（平衡位置）时，弹簧的最大伸长和弹性力是多少？

  (2) 如将物体突然放手，物体到达最低位置时，弹簧的伸长和弹性力各是多少？物体经过平衡位置时的速度是多少？

  #solu

  设弹簧相对原长的伸长量为 $x$。

  (1) 慢慢放下时，物体始终近似处于平衡状态。到达静止的平衡位置时，有

  $ k x_0 = m g $

  因此弹簧的伸长为

  $ x_0 = (m g) / k $

  弹性力大小为

  $ F = k x_0 = m g $

  弹簧的长度为

  $ l = l_0 + (m g) / k $

  (2) 突然放手时，初始位置弹簧不伸长，物体由静止开始下落。到最低位置时，速度为零。由机械能守恒，

  $ m g x = 1 / 2 k x^2 $

  解得非零解

  $ x = (2 m g) / k $

  所以最低位置时弹簧的伸长为

  $ x_max = (2 m g) / k $

  弹性力大小为

  $ F_max = k x_max = 2 m g $

  当物体经过平衡位置时，$x = x_0 = (m g) / k$。由机械能守恒，

  $ m g x_0 = 1 / 2 k x_0^2 + 1 / 2 m v^2 $

  代入 $x_0 = (m g) / k$，得

  $ 1 / 2 m v^2 = m g dot (m g) / k - 1 / 2 k ((m g) / k)^2
    = (m^2 g^2) / (2 k)
  $

  因此

  $ v = g sqrt(m / k) $

- 2-26. 如图所示，为一种测定子弹速度的方法。子弹水平地射入一端固定在弹簧上的木块内，由弹簧压缩的距离求出子弹的速度。已知子弹质量是 $0.02 "kg"$，木块质量是 $8.98 "kg"$。弹簧的劲度系数是 $100 "N/m"$，子弹射入木块后，弹簧被压缩 $10 "cm"$。设木块与平面间的动摩擦因数为 $0.2$，求子弹的速度。

  #align(center, image("./images/2-ex-26.png", width: 35%))

  #solu

  设子弹质量为 $m$，木块质量为 $M$，子弹射入木块前的速度为 $v$，射入后木块和子弹共同速度为 $V$。子弹射入木块的时间很短，在水平方向上可用动量守恒：

  $ m v = (M + m) V $

  子弹射入木块后，木块和子弹一起压缩弹簧。设最大压缩量为 $x$，则在压缩到最大时速度为零。由能量关系，

  $ 1 / 2 (M + m) V^2 = 1 / 2 k x^2 + µ (M + m) g x $

  因此

  $ V
    &= sqrt(k x^2 / (M + m) + 2 µ g x) \
    &approx 0.709 "m/s"
  $

  由动量守恒式，

  $ v
    &= (M + m) / m V \
    &= 9.00 / 0.02 dot sqrt((100 dot 0.10^2) / 9.00 + 2 dot 0.2 dot 9.8 dot 0.10) \
    &approx 319.2 "m/s"
  $

  所以子弹的速度约为

  $ v = 319.2 "m/s" $

- 2-41. 火箭起飞时，从尾部喷出的气体的速度为 $3 000 "m/s"$，每秒喷出的气体质量为 $600 "kg"$。若火箭的质量为 $50 "t"$，求火箭得到的加速度。

  #solu

  取竖直向上为正。设火箭某时刻质量为 $m$，速度为 $v$；喷气相对火箭向下的速度为 $u = 3 000 "m/s"$ 

  在时间 $dif t$ 内喷出气体质量 $dif m$。喷出后，气体相对地面的速度为 $v - u$，火箭速度变为 $v + dif v$。则系统动量的微分为

  $ dif p
    &= (m - dif m) (v + dif v) + dif m (v - u) - m v \
    &= m dif v - dif m dif v - u dif m
  $

  由动量定理，

  $ F
    &= dd(p, t) \
    &= m dd(v, t) - u dd(m, t) \
    &= m a - u dd(m, t)
  $

  外力仅有重力，即
  
  $ F = - m g $

  所以

  $ - m g &= m a - u dd(m, t) \
    a
    &= u/m dd(m, t) - g \
    &= (3.0 times 10^3 dot 600) / (5.0 times 10^4) - 9.8 \
    &= 26.2 "m/s"^2
  $

  方向竖直向上。
 