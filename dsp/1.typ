#import "@preview/quick-maths:0.2.1": shorthands
#import "../typst/basic.typ": *

#set page(margin: 1cm, paper: "a4", numbering: "1")
#set text(lang: "zh", font: "Noto Sans CJK SC")
#set list(marker: ([◦], [•]))

#show math.equation.where(block: true): el => [
  #block(width: 100%, inset: 0em, [#set align(center); #el])
]
#show: shorthands.with(
  ($...$, $dots.c.h$),
)

#let otherwise = [其它]
#let example(id, el) = text(blue, [
  ==== 例 #id
  #el
])
#let solution = [*解：*]

#let ssum(var: $i$) = $sum_(var = -oo)^(+oo)$

= 1 时域离散信号和时域离散系统

= 1.1 绪论

= 1.2 时域离散信号

=== 离散信号和连续信号的关系

记离散时间信号空间为 $cal(X) = {x | x: ZZ -> CC}$.

以采样周期 $T_s > 0$ 对连续信号采样：

$ f(t) &= sin Ω t quad (t in RR) \
  x(n) &= f(n T_s) = sin ω n quad (n in ZZ, ω = Ω T_s)
$

=== 序列的表示

+ 用 ${ dot }$ 表示序列

  $ x = {..., x_(-1), underline(x_0), x_1, ...} $

+ 用公式表示序列

  $ x(n) = f(n) $

+ 用图形表示

== 1.2.1 常用典型序列

=== 单位脉冲序列 $δ(n)$

$ δ(n) = cases(
    1 &quad (n = 0),
    0 &quad (otherwise)
  )
$

任何序列都可用单位脉冲序列的加权和表示：

$ x(n) = ssum() x(i) δ(n - i) $

=== 单位阶跃序列 $u(n)$

$ u(n) = cases(
    1 &quad (n >= 0),
    0 &quad (otherwise)
  )
$

=== 单位矩形序列 $R_N (n) quad (N in ZZ^+)$

$ R_N (n) &= cases(
    1 &quad (0 <= n < N),
    0 &quad (otherwise)
  ) \
  \#{n mid(|) R_N (n) = 1} &= N
$

=== 实指数序列

$ x(n) = a^n u(n), quad a in RR, a != 0 $

=== 复指数序列

$ x(n)
  &= ee^((σ + jj ω_0) n) \
  &= ee^(σ n) ee^(jj ω_0 n) \
  &= ee^(σ n) (cos ω_0 n + jj sin ω_0 n)
$

其中，$ee^(σ n)$ 是实指数序列，$ee^(jj ω_0 n)$ 是纯虚指数序列.

=== 周期序列

若存在正整数 $N$，使得

$ x(n + N) = x(n), quad forall n in ZZ $

则 $x$ 为周期序列，$N$ 为其一个周期，其中最小的正整数周期称为最小正周期.

==== 正弦序列的周期

当 $ω_0 != 0$ 时，连续函数 $sin ω_0 t$ 的最小正周期为 $(2 π) / abs(ω_0)$；对于非恒零的离散正弦序列 $sin ω_0 n$，周期条件为

$ ω_0 N = 2 k π, quad N in ZZ^+, k in ZZ. $

因此，正弦序列为周期序列当且仅当 $ω_0 / (2 π) in QQ$. 若

$ ω_0 / (2 π) = p/q, quad p in ZZ, q in ZZ^+, gcd(abs(p), q) = 1 $

则非恒零序列的最小正周期为 $N = q$.

特别地，当 $ω_0 in π ZZ$ 时，序列恒为零，最小正周期为 $1$.

#example(1, [
求 $x(n) = 2 sin (π/16 n) + cos (π/8 n)$ 的周期 $N$.

#solution

$ N_1 &= N[sin (π/16 n)] = 32 \
  N_2 &= N[cos(π/8 n)] = 16 \
  N &= lcm(N_1, N_2) = 32
$

注意：两个周期序列的最小正周期的最小公倍数一定是其和的一个周期，但不一定是最小正周期.
])

== 1.2.2 序列的运算

=== 加法和乘法

$ (x_1 + x_2) (n) &= x_1(n) + x_2(n) \
  (x_1 x_2) (n) &= x_1(n) x_2(n)
$

==== 抽样性质

$ x(n) δ(n) &= x(0) δ(n) \
  x(n) δ(n - n_0) &= x(n_0) δ(n - n_0) \
$

=== 移位、翻转及尺度变换

==== 移位序列

$x(n - n_0) quad (n_0 in ZZ)$ 当 $n_0$ 为正/负时，是把 $x(n)$ 右/左移 $abs(n_0)$ 个单位形成的序列，称为 $x(n)$ 的延时/超前序列.

==== 翻转序列

$x(-n)$ 称为 $x(n)$ 的翻转序列.

==== 尺度变换序列

$x(m n) quad (m in ZZ^+)$ 为 $x(n)$ 在时间轴上作尺度变换——每 $m$ 个点取 $1$ 点（称为抽取）——形成的序列.

=== 卷积序列

$ (x_1 * x_2)(n) = ssum() x_1(i) x_2(n - i) $

以下假定卷积和绝对收敛.

==== 交换律

$ (x_2 * x_1)(n)
  &= sum_(i, j \ i + j = n) x_2(i) x_1(j) \
  &= sum_(j, i \ i + j = n) x_1(i) x_2(j) \
  &= (x_1 * x_2)(n)
$

或

$ (x_2 * x_1)(n)
  &= ssum() x_2(i) x_1(n - i) \
  &= ssum() x_1(n - (n - i)) x_2(n - i) \
  &= ssum() x_1(i)x_2(n - i) \
  &= (x_1 * x_2)(n)
$


= 1.3 时域离散系统

时域离散系统是信号空间上的映射 $T: cal(X) -> cal(X)$，可以描述为

$ y = T[x], quad y(n) = T[x](n) $

其中 $x$ 是系统输入序列，$y$ 是系统输出序列，$T$ 是系统算子.

== 1.3.1 线性系统

若对任意输入序列及标量，系统均满足线性叠加原理，则称为线性系统，即

$ cases(
    T[x_1 + x_2] &= T[x_1] + T[x_2],
    T[a x] &= a T[x]
  )
$

或

$ T[a x_1 + b x_2] = a T[x_1] + b T[x_2] $

== 1.3.2 时不变系统

若输入序列的时移仅引起输出序列相同的时移，则称该系统为时不变系统，即对任意输入序列 $x$ 及 $k, n in ZZ$，有

$ T[x(dot - k)](n) = T[x](n - k) $

其中 $x(dot - k) := (n mapsto x(n - k))$.

定义时移算子 $S_k$：

$ S_k[x](n) := x(n - k) $

则时不变性可以等价地描述为

$ T[S_k [x]] &= S_k [T[x]] \
  T S_k &= S_k T
$

即系统算子与任意时移算子可交换.

== 1.3.3 线性时不变系统及其输入与输出之间的关系

