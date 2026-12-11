#import "arr.typ"

// Arithmetic
#let pm = math.plus.minus
#let mp = math.minus.plus
#let ee = math.upright("e")

// Function
#let dom = math.op("dom")

// Vector
#let ve = math.bold
#let angleof(x, y) = $angle.l #x, #y angle.r$
#let Proj = math.op("Proj")

// Differential
#let De = math.Delta
#let de = math.delta
#let par = math.partial
#let ddot = math.dot.double

#let pretty-pow(base, deg) = {
  if (deg == 1) {
    base
  }
  else {
    $#base^#deg$
  }
}

#let opop(op) = (fun, ..vars) => {
  let deg-total = 0
  let base0 = none
  let deg0 = 0
  let terms = ()

  vars = vars.pos()

  if vars.len() == 0 {
    vars.push($fun$)
    fun = ""
  }

  for var in vars {
    let (base, deg) = if type(var) == content and var.has("t") and var.has("base") {
      (var.base, int(var.t.text))
    }
    else {
      (var, 1)
    }

    deg-total += deg

    if base0 != base and base0 != none {
      terms.push($op #pretty-pow(base0, deg0)$)
      deg0 = 0
    }

    base0 = base
    deg0 = deg
  }
  if base0 != none {
    terms.push($op #pretty-pow(base0, deg0)$)
  }

  let numer = $#pretty-pow(op, deg-total) fun$
  let denom = terms.join("")
  return $numer / denom$
}

#let dd = opop(math.dif)
#let pp = opop(math.partial)

// Integral
#let int = $integral$
#let iint = $integral.double$
#let iiint = $integral.triple$
#let oint = $integral.cont$
#let oiint = $integral.surf$
#let oiiint = $integral.vol$

// Complex
#let Re = $op("Re")$
#let Im = $op("Im")$
#let Arg = $op("Arg")$
#let ii = $upright(i)$
#let jj = $upright(j)$
#let kk = $upright(k)$
#let vi = $bold(i)$
#let vj = $bold(j)$
#let vk = $bold(k)$

// Matrix
#let matdet(..rows) = {
  math.mat(delim: "|", ..rows.pos())
}

#let dmatdet(..rows) = {
  matdet(..rows
    .pos()
    .map(row => row.map(math.display))
  )
}

#let bmat = math.mat.with(delim: ("[", "]"))

#let TT = $sans(upright(T))$

// Display
#let dcases(..children) = {
  math.cases(..children.pos().map(math.display))
}

#let at(expr, vals, sup: none) = $lr(#expr |)_#vals^#sup$

// Logic
#let Exists(..var) = {
  let var_list = var.pos().join($,$)
  $exists #var_list. thick$
}
#let Forall(..var) = {
  let var_list = var.pos().join($,$)
  $forall #var_list. thick$
}

#let iso = $tilde.equiv$

#let implies = $arrow.r.double$
#let notimplies = $arrow.r.double.not$

#let nin = $in.not$

// Physics
#let unit(text) = $#h(4pt, weak: true) upright(#text)$
#let x10(exp) = $times 10^(#exp)$

#let hbar = sym.planck

// Typography
#let hr = line(length: 100%)
#let comment(content) = text(eastern, [#math.quad (#content)])