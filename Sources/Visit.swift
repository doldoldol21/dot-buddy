import AppKit

// Visits: another app on the desktop can have a little character of its own, and the pet drops in to say hello.
// The app has to answer first, so nothing happens with apps that don't know about this, and the pet knows no app by name. How an app takes part: docs/visits.md
let VISIT_NAME = Notification.Name(BUNDLE_ID + ".visit")                             // pet -> apps: knock, hello, bye
let WELCOME_NAME = Notification.Name(BUNDLE_ID + ".welcome")                         // app -> pet: where to stand

struct Visit {
  enum Step { case none, knocked, look, down, here, greeted }
  var step = Step.none, window = 0, until = 0.0
  var off = CGVector.zero, friendX: CGFloat = 0, backX: CGFloat = 0                // Spot from the window's bottom-left corner; friend's x and the way back from its left edge
  var same = false, next = 0.0, again = 0.0, forced = false
  var floorID: String { "w\(window):visit:x" }                                     // ":x" keeps it out of every list of places to go; the first part is the owner, like other floors
  var side: Int { friendX < off.dx ? -1 : 1 }
  var active: Bool { step != .none && step != .knocked }
}

/// The app's answer, checked: numbers are finite and the spot is inside the window it was asked about
func parseWelcome(_ s: String, window: Int, rect: CGRect) -> (x: CGFloat, y: CGFloat, friendX: CGFloat, chara: String)? {
  guard s.utf8.count < 1000, let d = s.data(using: .utf8), let j = try? JSONSerialization.jsonObject(with: d) as? [String: Any],
        (j["window"] as? NSNumber)?.intValue == window,
        let x = (j["x"] as? NSNumber)?.doubleValue, let y = (j["y"] as? NSNumber)?.doubleValue, let f = (j["friendX"] as? NSNumber)?.doubleValue,
        x.isFinite, y.isFinite, f.isFinite, rect.contains(CGPoint(x: x, y: y)), f >= rect.minX, f <= rect.maxX else { return nil }
  return (CGFloat(x), CGFloat(y), CGFloat(f), j["chara"] as? String ?? "")
}
/// At most two visits a day, three hours apart
func visitDue(now: Double, last: Double, today: Int) -> Bool { today < 2 && (now - last > 3 * 3600 || last > now) }

extension Pet {
  var charaKey: String { chara.id.replacingOccurrences(of: "pack:", with: "") }
  func listenForVisits() {
    DistributedNotificationCenter.default().addObserver(forName: WELCOME_NAME, object: nil, queue: .main) { [weak self] n in
      if let self, let s = n.object as? String { self.onWelcome(s) }
    }
  }
  private func tell(_ step: String) {
    let j: [String: Any] = ["step": step, "window": visit.window, "chara": charaKey, "width": Double(halfW * 2)]
    guard let d = try? JSONSerialization.data(withJSONObject: j, options: [.sortedKeys]) else { return }
    if prof { FileHandle.standardError.write("  VISIT \(step) w\(visit.window)\n".data(using: .utf8)!) }
    DistributedNotificationCenter.default().postNotificationName(VISIT_NAME, object: String(decoding: d, as: UTF8.self), userInfo: nil, deliverImmediately: true)
  }
  private var visitsToday: Int {
    let at = UD.double(forKey: "visitAt")
    return at > 0 && Calendar.current.isDateInToday(Date(timeIntervalSince1970: at)) ? UD.integer(forKey: "visitN") : 0
  }
  /// Awake, on top of a window, with nothing on its mind
  private var freeToVisit: Bool {
    guard mood != .ask, !calling, showing == nil, chatUntil <= now, chatQueue.isEmpty, !screenLocked, !away, graceUntil == 0, NSEvent.pressedMouseButtons == 0, rideOff == .zero,
          let f = floor, f.kind == .window, window.occlusionState.contains(.visible) else { return false }
    switch act { case .stand, .walk, .stroll, .hum, .cheer, .work: return true; default: return false }
  }
  /// Every tick: knock when it is time, and notice when something else (a drag, a closed window) ended the visit
  func stepVisit(_ t: Double) {
    switch visit.step {
    case .none:
      guard visit.forced || t >= visit.next else { return }
      visit.next = t + 1
      guard freeToVisit, let f = floor, let num = Int(f.owner.dropFirst()) else { return }
      // Once per stay: it is on a window for some ten seconds at a time, so a rare random check missed nearly every chance. The daily limit keeps visits rare
      guard visit.forced || (num != visit.window || t >= visit.again) && !NSWorkspace.shared.accessibilityDisplayShouldReduceMotion
              && visitDue(now: Date().timeIntervalSince1970, last: UD.double(forKey: "visitAt"), today: visitsToday) else { return }
      visit.again = t + 60
      visit.window = num; visit.step = .knocked; visit.until = t + 1.5; tell("knock")
    case .knocked: if t > visit.until { visit.step = .none }                         // Nobody answered
    case .look: if floor?.owner != "w\(visit.window)" { endVisit() }
    case .down: if case .jump = act {} else if floorID == visit.floorID { arrive(t) } else { endVisit() }
    case .here, .greeted: if floorID != visit.floorID || t > visit.until { let on = floorID == visit.floorID; endVisit(); if on { leaveVisit() } }
    }
  }
  func onWelcome(_ s: String) {
    let t = now
    guard visit.step == .knocked, t <= visit.until, freeToVisit, let f = floor, f.owner == "w\(visit.window)",
          let w = parseWelcome(s, window: visit.window, rect: f.rect) else { return }
    visit.forced = false
    visit.off = CGVector(dx: w.x - f.rect.minX, dy: w.y - f.rect.minY); visit.friendX = w.friendX - f.rect.minX; visit.backX = pos.x - f.rect.minX
    visit.same = w.chara == charaKey; visit.step = .look
    act = .peek(w.x >= pos.x ? 1 : -1); actUntil = t + 0.9; schedule(1.0 / 12)      // Someone is down there
  }
  /// The spot it stands on, from where the window is now (nil without a visit)
  func visitFloor(_ rect: CGRect?) -> Floor? {
    guard visit.active, let r = rect else { return nil }
    let p = CGPoint(x: r.minX + visit.off.dx, y: r.minY + visit.off.dy)
    return Floor(id: visit.floorID, owner: "w\(visit.window)", kind: .window, y: p.y, x0: p.x - halfW * 1.5, x1: p.x + halfW * 1.5, bottom: r.minY, rect: r)
  }
  /// After every window scan: the scan doesn't know this floor. First in the list, so a moved window carries the pet along on it and not on its top edge
  func keepVisitFloor() {
    guard visit.active, let i = scene.order.firstIndex(of: visit.window), i < scene.walls.count, let f = visitFloor(scene.walls[i]) else { return }
    floors.insert(f, at: 0)
  }
  /// Called when an action ends (decide): the next part of the visit. False when there is no visit going on
  func visitNext(_ t: Double) -> Bool {
    switch visit.step {
    case .none, .knocked, .down: return false
    case .look:
      guard mood != .ask, let here = floor, let f = visitFloor(here.rect) else { endVisit(); return false }
      floors.removeAll { $0.id == f.id }; floors.insert(f, at: 0)
      let drop = Double(abs(here.y - f.y)), x = f.mid
      visit.step = .down; standLook = visit.side
      actUntil = t + 0.08 + 0.4 + drop / 1500 + 0.9
      edgeHop(to: CGPoint(x: x, y: f.y), then: .stand, floor: f.id, dur: 0.4 + drop / 1500, peak: 24)
      return true
    case .here:
      guard mood != .ask else { endVisit(); leaveVisit(); return true }
      visit.step = .greeted
      act = .react(.wave, t, 2.4)
      if chatty > 0, showing == nil { lastChat = t; showChat(visit.same ? T("어, 나다!", "Hey, that's me!") : T("안녕!", "Hi there!"), t); dotsUntil = t; typeNext = min(typeNext, t + 0.1) }   // No "..." first: the wave is short
      return true
    case .greeted: endVisit(); leaveVisit(); return true
    }
  }
  private func arrive(_ t: Double) {
    let today = visitsToday
    UD.set(today + 1, forKey: "visitN"); UD.set(Date().timeIntervalSince1970, forKey: "visitAt")
    visit.step = .here; visit.until = t + 8; landUntil = t + 0.14; dustT0 = t
    if visit.same { startleUntil = t + 0.8 }                                         // Its own face
    tell("hello")
  }
  private func endVisit() { let told = visit.step == .here || visit.step == .greeted; visit.step = .none; if told { tell("bye") } }
  /// Back up to where it came from; if that edge is covered now, dive out to the nearest place
  private func leaveVisit() {
    guard let here = floor else { act = .fall; return }
    let tops = floors.filter { $0.owner == here.owner && !$0.id.hasSuffix(":x") }, x = here.rect.minX + visit.backX
    if let top = tops.min(by: { abs(min(max(x, $0.x0), $0.x1) - x) < abs(min(max(x, $1.x0), $1.x1) - x) }) {
      edgeHop(to: CGPoint(x: min(max(x, top.x0 + halfW), top.x1 - halfW), y: top.y), then: .react(.hop, now, 0.5), floor: top.id, dur: 0.4 + Double(abs(top.y - here.y)) / 1500, peak: 24)
    } else if let to = nearMe(floors.filter { !$0.id.hasSuffix(":x") }).min(by: { dist($0) < dist($1) }) { dive(to: to) } else { act = .fall }
  }
}
