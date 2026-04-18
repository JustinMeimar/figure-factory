#import "styles/base.typ": *
#import "styles/default.typ": *
#import "styles/clean.typ": *
#import "layout.typ": *
#import "shape.typ": *
#import "chart.typ": *
#import "graph.typ": *

#let figure-page(style: default-style, body) = {
  set page(width: auto, height: auto, margin: 1.5em, fill: none)
  set text(font: style.fonts.sans, size: 11pt)
  body
}
