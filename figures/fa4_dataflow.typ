#import "@preview/cetz:0.3.4"
#import "../lib/diagram.typ": *

#show: figure-page.with(style: clean-style)

#let blue   = rgb("#dce6f5")
#let yellow = rgb("#fef3d5")
#let green  = rgb("#e2f0d9")
#let purple = rgb("#e8daf5")
#let lime   = rgb("#ebf5d5")

#let col-l = -3.0
#let col-r = 3.0

#let nodes = (
  (id: "load_K",     label: "load_K",     pos: (col-l, 0),     fill: blue),
  (id: "load_V",     label: "load_V",     pos: (col-r, 0),     fill: blue),
  (id: "umma_qk_0",  label: "umma_qk_0",  pos: (col-l, -2),    fill: yellow),
  (id: "umma_qk_1",  label: "umma_qk_1",  pos: (col-r, -2),    fill: yellow),
  (id: "rowmax_0",   label: "rowmax_0",   pos: (col-l, -4),    fill: green),
  (id: "rowmax_1",   label: "rowmax_1",   pos: (col-r, -4),    fill: purple),
  (id: "softmax_0",  label: "softmax_0",  pos: (col-l - 1.5, -6), fill: green),
  (id: "rescale_0",  label: "rescale_0",  pos: (col-l + 1.5, -6), fill: yellow),
  (id: "softmax_1",  label: "softmax_1",  pos: (col-r - 1.5, -6), fill: purple),
  (id: "rescale_1",  label: "rescale_1",  pos: (col-r + 1.5, -6), fill: yellow),
  (id: "rowsum_0",   label: "rowsum_0",   pos: (col-l - 1.5, -8), fill: lime),
  (id: "umma_pv_0",  label: "umma_pv_0",  pos: (col-l + 1.5, -8), fill: yellow),
  (id: "rowsum_1",   label: "rowsum_1",   pos: (col-r - 1.5, -8), fill: purple),
  (id: "umma_pv_1",  label: "umma_pv_1",  pos: (col-r + 1.5, -8), fill: yellow),
)

#let edges = (
  (from: "load_K",    to: "umma_qk_0",  label: [K]),
  (from: "load_K",    to: "umma_qk_1",  label: [K]),
  (from: "load_V",    to: "umma_pv_0",  label: [V], bend: -3.5, label-pos: 0.5),
  (from: "load_V",    to: "umma_pv_1",  label: [V], bend: 3.5, label-pos: 0.5),
  (from: "umma_qk_0", to: "rowmax_0",   label: [S0]),
  (from: "umma_qk_1", to: "rowmax_1",   label: [S1]),
  (from: "rowmax_0",  to: "softmax_0",  label: [m0],     label-pos: 0.45),
  (from: "rowmax_0",  to: "rescale_0",  label: [old_m0], label-pos: 0.45),
  (from: "rowmax_1",  to: "softmax_1",  label: [m1],     label-pos: 0.45),
  (from: "rowmax_1",  to: "rescale_1",  label: [old_m1], label-pos: 0.45),
  (from: "softmax_0", to: "rowsum_0",   label: [P0]),
  (from: "softmax_0", to: "umma_pv_0",  label: [P0]),
  (from: "softmax_1", to: "rowsum_1",   label: [P1]),
  (from: "softmax_1", to: "umma_pv_1",  label: [P1]),
  (from: "rescale_0", to: "umma_pv_0",  label: [O0]),
  (from: "rescale_1", to: "umma_pv_1",  label: [O1]),
  (from: "umma_qk_0", to: "softmax_0",  label: [S0], bend: -0.8, label-sep: -0.3),
)

#cetz.canvas({
  graph(nodes, edges, title: [FA4 Same-Iteration Data Flow (18 edges, d=0)], style: clean-style)
})
