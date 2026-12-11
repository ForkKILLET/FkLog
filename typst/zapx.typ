#import "@local/zap:0.5.0": component, interface, wire, node, cetz, styles
#import cetz.draw: anchor, line, polygon, on-layer

#let dground(name, node, ..params) = {
  assert(params.pos().len() == 0, message: "dground supports only one node")

  // Ground style
  let const = (
    width: 0.6,
    distance: 0.8,
  )

  // Drawing function
  let draw(ctx, position, style) = {
    let dx = const.width / 2
    let dy = const.distance

    wire((0, 0), (0, -dy))
    line((-dx, -dy), (dx, -dy))
    interface((-dx, -dy), (dx, dy))
    anchor("default", (0, 0))
  }

  // Component call
  component("dground", name, node, draw: draw, ..params)
}

#let joint = node.with(radius: 0.1)
#let onode = node.with(fill: false, radius: 0.1)