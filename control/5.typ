#set page(margin: 1cm, paper: "iso-b5", numbering: "1")
#set text(font: "Sarasa Mono SC", lang: "zh")
#show math.equation.where(block: true): el => [
  #block(width: 100%, inset: 0em, [
    #set align(center)
    #el
  ])
]

#import "@preview/ouset:0.2.0": *
#import "../typst/basic.typ": *

- 比例环节

  $G(s) = K$

- 积分环节

  $G(s) = 1 / (s)$

- 微分环节

  $G(s) = s$

- 惯性环节

  $G(s) = 1 / (1 + T s)$

- 一阶微分环节

  $G(s) = 1 + T s$

- 振荡环节

  $G(s) = display(1 / (s^2 / (ω_n^2) + (2 ζ s) / ω_n + 1))$