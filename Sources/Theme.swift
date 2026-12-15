import CoreGraphics

// Bubble colours, by meaning. The values come from Tokens.swift, the shared design tokens of Dot Buddy's products
// (dot-buddy/characters, design/tokens/): change a colour there, not here. Characters, props and pixel emoji are drawings
// and keep their own colours. Bubbles are light in dark mode too, like the characters, so only the day palette is used.
extension TokenColor {
  var cg: CGColor { CGColor(red: CGFloat(r) / 255, green: CGFloat(g) / 255, blue: CGFloat(b) / 255, alpha: 1) }
  var rgba: UInt32 { UInt32(r) << 24 | UInt32(g) << 16 | UInt32(b) << 8 | 0xff }
}
enum BubbleColor {
  private static let t = Tokens.light
  static let fill = t.bg, askFill = t.warnSoft, doneFill = t.okSoft, edge = t.ink       // notices and the status bubble
  static let chatFill = t.surface, chatEdge = t.lineStrong                              // what the buddy says
  static let ink = t.ink, done = t.ok, ask = t.warn, alert = t.danger                   // text and marks
}
