#import "@preview/cetz:0.3.4"
#import "styles/base.typ": *
#import "styles/default.typ": default-style

#let graph-node(id, label, pos, node-fill: luma(245), node-stroke: auto, style: default-style) = {
  import cetz.draw: *
  let g = style.graph
  let w = g.node-width
  let h = g.node-height
  let r = g.node-radius
  let s = if node-stroke == auto { (paint: luma(160), thickness: g.node-stroke) } else { node-stroke }
  let x = pos.at(0)
  let y = pos.at(1)

  rect(
    (x - w / 2, y + h / 2),
    (x + w / 2, y - h / 2),
    radius: r,
    fill: node-fill,
    stroke: s,
    name: id,
  )
  content(
    (x, y),
    text(font: style.fonts.sans, size: g.node-text-size, weight: "regular", raw(label)),
  )
}

#let graph-edge(from-pos, to-pos, bend: 0, label: none, label-pos: 0.3, label-sep: 0, dash: none, style: default-style) = {
  import cetz.draw: *
  let g = style.graph
  let h = g.node-height

  let sx = from-pos.at(0)
  let sy = from-pos.at(1) - h / 2
  let tx = to-pos.at(0)
  let ty = to-pos.at(1) + h / 2
  let gap = sy - ty

  let c1 = (sx + bend, sy - gap * 0.4)
  let c2 = (tx + bend, ty + gap * 0.4)

  let stroke-style = (
    paint: g.edge-paint,
    thickness: g.edge-stroke,
    ..if dash != none { (dash: dash) } else { (:) },
  )

  bezier(
    (sx, sy), (tx, ty), c1, c2,
    stroke: stroke-style,
    mark: (end: ">", fill: g.edge-paint, size: 0.25),
  )

  if label != none {
    let t = label-pos
    let u = 1 - t
    let mx = u*u*u * sx + 3*u*u*t * c1.at(0) + 3*u*t*t * c2.at(0) + t*t*t * tx + label-sep
    let my = u*u*u * sy + 3*u*u*t * c1.at(1) + 3*u*t*t * c2.at(1) + t*t*t * ty
    content(
      (mx, my),
      frame: "rect",
      fill: white,
      stroke: none,
      padding: 0.06,
      text(size: g.label-size, fill: luma(80), label),
    )
  }
}

#let graph(nodes, edges, title: none, style: default-style) = {
  import cetz.draw: *
  let g = style.graph

  if title != none {
    content(
      (0, 0),
      anchor: "south",
      padding: 0.3,
      text(font: style.fonts.sans, size: 10pt, weight: "regular", title),
    )
  }

  let pos-map = (:)
  for n in nodes {
    pos-map.insert(n.id, n.pos)
  }

  for n in nodes {
    graph-node(
      n.id,
      n.label,
      n.pos,
      node-fill: n.at("fill", default: luma(245)),
      node-stroke: n.at("stroke", default: auto),
      style: style,
    )
  }

  for e in edges {
    graph-edge(
      pos-map.at(e.from),
      pos-map.at(e.to),
      bend: e.at("bend", default: 0),
      label: e.at("label", default: none),
      label-pos: e.at("label-pos", default: 0.3),
      label-sep: e.at("label-sep", default: 0),
      dash: e.at("dash", default: none),
      style: style,
    )
  }
}
