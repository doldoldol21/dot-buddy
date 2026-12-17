# Visits: let the pet say hello to your app's character

If your Mac app shows a little character of its own, Dot Buddy's pet can drop in next to it, wave and leave. Your app has to answer first; with any other app nothing happens.

A visit is one of the things the pet just does now and then, at random. It happens only while the pet is awake on top of your window with nothing to tell the user. It never happens with Reduce Motion on.

## Messages

Both directions are distributed notifications whose `object` is a JSON string. Nothing leaves the Mac.

| Name | From | Fields |
|---|---|---|
| `io.github.doldoldol21.dot-buddy.visit` | the pet | `step`, `window`, `chara`, `width` |
| `io.github.doldoldol21.dot-buddy.welcome` | your app | `window`, `x`, `y`, `friendX`, `chara` |

1. `step: "knock"`: the pet stands on window number `window` (`NSWindow.windowNumber`). If it is yours and your character is free, answer with `welcome` within 1.5 seconds. If it isn't a good moment, don't answer. It asks again another time.
2. `step: "hello"`: it has landed. Let your character react. The pet stays about 3 seconds.
3. `step: "bye"`: it is leaving. Go back to normal. Also go back by yourself after 6 seconds, in case the pet was quit.

| Field | Meaning |
|---|---|
| `chara` | character ID without the `pack:` prefix, such as `pip`. If yours is the same, the pet is startled to see itself |
| `width` | the pet's body width in points; leave at least this much room |
| `x`, `y` | where its feet go: the middle of its body and the line it stands on, in screen points from the bottom left (`NSWindow.convertPoint(toScreen:)`). Must be inside the window |
| `friendX` | the middle of your character, so the pet looks that way |

Post with `deliverImmediately: true`, or an app in the background doesn't get it. If the window moves, the pet moves along; if it closes, the pet falls off as usual.

## Try it

[`tests/visit-host.swift`](../tests/visit-host.swift) is a small window that answers: `swift tests/visit-host.swift 60 pip`.

