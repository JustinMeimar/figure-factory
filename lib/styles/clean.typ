#import "base.typ": *
#import "default.typ": default-style

#let clean-style = merge-style(default-style, (
  fonts: (sans: "Liberation Sans"),
  roles: (
    header:         (fill: luma(240), stroke: 0.4pt + luma(200), text-weight: "semibold"),
    cell:           (fill: luma(250), stroke: 0.4pt + luma(210)),
    cell-alt:       (fill: luma(245), stroke: 0.4pt + luma(210)),
    code:           (fill: luma(250), stroke: 0.4pt + luma(210)),
    code-highlight: (fill: luma(230)),
  ),
  connector: (stroke-weight: 0.5pt, paint: luma(100)),
  geometry: (border-weight: 0.6pt, node-radius: 6pt),
  graph: (
    node-stroke: 0.6pt,
    edge-stroke: 0.5pt,
    edge-paint: luma(100),
  ),
))
