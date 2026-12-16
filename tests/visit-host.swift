// A small window with a "character" that answers the pet's knock, for trying visits (docs/visits.md) without another app.
//   swift tests/visit-host.swift [seconds] [chara]      prints "window <number>", then every message from the pet
import AppKit

setvbuf(stdout, nil, _IOLBF, 0)
let ID = "io.github.doldoldol21.dot-buddy", secs = Double(CommandLine.arguments.dropFirst().first ?? "") ?? 60
let chara = CommandLine.arguments.dropFirst(2).first ?? "pip"
NSApplication.shared.setActivationPolicy(.accessory)
let at = Int(ProcessInfo.processInfo.environment["VISIT_SCREEN"] ?? "") ?? 0           // which display, 0 = the main one
let s = NSScreen.screens[min(max(at, 0), NSScreen.screens.count - 1)].visibleFrame
let w = NSWindow(contentRect: NSRect(x: s.midX - 210, y: s.midY - 260, width: 420, height: 520), styleMask: [.titled], backing: .buffered, defer: false)
w.title = "Visit test"
let dot = NSView(frame: NSRect(x: 30, y: 60, width: 30, height: 30)); dot.wantsLayer = true; dot.layer?.backgroundColor = NSColor.systemBlue.cgColor
w.contentView!.addSubview(dot)
w.orderFrontRegardless()
print("window \(w.windowNumber)")
DistributedNotificationCenter.default().addObserver(forName: .init(ID + ".visit"), object: nil, queue: .main) { n in
  guard let t = n.object as? String, let j = try? JSONSerialization.jsonObject(with: Data(t.utf8)) as? [String: Any], (j["window"] as? Int) == w.windowNumber, let step = j["step"] as? String else { return }
  print("\(step) \(t)")
  dot.layer?.backgroundColor = (step == "hello" ? NSColor.systemGreen : NSColor.systemBlue).cgColor
  if step == "hello" {                                                             // VISIT_DO=close or move: what happens to the window while the pet is there
    let what = ProcessInfo.processInfo.environment["VISIT_DO"]
    DispatchQueue.main.asyncAfter(deadline: .now() + 1) { if what == "close" { w.orderOut(nil) } else if what == "move" { w.setFrameOrigin(NSPoint(x: w.frame.minX + 60, y: w.frame.minY - 40)) } }
  }
  guard step == "knock" else { return }
  let f = w.frame, a: [String: Any] = ["window": w.windowNumber, "x": f.minX + 200, "y": f.minY + 60, "friendX": f.minX + 45, "chara": chara]
  DistributedNotificationCenter.default().postNotificationName(.init(ID + ".welcome"), object: String(decoding: try! JSONSerialization.data(withJSONObject: a), as: UTF8.self), userInfo: nil, deliverImmediately: true)
}
DispatchQueue.main.asyncAfter(deadline: .now() + secs) { exit(0) }
NSApplication.shared.run()
