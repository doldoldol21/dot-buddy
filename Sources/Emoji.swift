import CoreGraphics

/// Pixel emoji for speech bubbles, drawn with dots like the check mark. Three heights match the Hangul ink height of each font:
/// 7 (Galmuri7 at 8 px), 9 (Galmuri9 at 10 px), 14 (16 px fonts). A frame is rows joined by "|"; "." is empty, "k" is the text color
/// The frames cycle while the bubble is up (fps per icon). A chat line asks for one with E(name, text): the icon replaces words that mean the same
let EMOJI_PAL: [Character: CGColor] = ["r": cg("#f06b8a"), "p": cg("#ffc4d0"), "w": cg("#d6f0ff"), "b": cg("#a4a8d8"), "l": cg("#cfe3f6"), "y": cg("#ffd84a"), "q": cg("#fff6c2"), "o": cg("#e67828"), "g": cg("#5aa86a"), "s": cg("#8a8f99"), "c": cg("#4f9ad0"), "d": cg("#3a7fb8"), "v": cg("#7a6ad8"), "n": cg("#b07a44"), "G": cg("#d39a1e"), "D": cg("#6a6fa8"), "R": cg("#e0505a"), "B": cg("#4f9ad0"), "Y": cg("#ffd84a"), "C": cg("#f08f9a"), "M": cg("#c2475a")]
struct Emoji { let fps: Double; let sizes: [Int: [[String]]] }
let EMOJI: [String: Emoji] = [
  "zzz": Emoji(fps: 2.5, sizes: [
    7: [
      "........|....bbbb|DDD...b.|..D..b..|.D..bbbb|DDD.....|........",
      "....DDDD|......D.|.....D..|bbb.DDDD|..b.....|.b......|bbb.....",
      "........|....bbbb|......b.|bbb..b..|..b.bbbb|.b......|bbb.....",
      "........|....bbbb|DDD...b.|..D..b..|.D..bbbb|DDD.....|........",
    ].map { $0.split(separator: "|").map(String.init) },
    9: [
      "........|....bbbb|......b.|.....b..|DDD.bbbb|..D.....|.D......|DDD.....|........",
      "....DDDD|......D.|.....D..|....DDDD|........|bbb.....|..b.....|.b......|bbb.....",
      "........|....bbbb|......b.|.....b..|....bbbb|bbb.....|..b.....|.b......|bbb.....",
      "........|....bbbb|......b.|.....b..|DDD.bbbb|..D.....|.D......|DDD.....|........",
    ].map { $0.split(separator: "|").map(String.init) },
    14: [
      "...............|.........bbbbbb|.............b.|............b..|...........b...|....bbbbb.b....|.......b.bbbbbb|......b........|.....b.........|DDDDbbbbb......|..D............|.D.............|DDDD...........|...............",
      "...............|.........bbbbbb|.............b.|............b..|....DDDDD..b...|.......D..b....|......D..bbbbbb|.....D.........|....DDDDD......|...............|bbbb...........|..b............|.b.............|bbbb...........",
      ".........DDDDDD|.............D.|............D..|...........D...|..........D....|....bbbbbDDDDDD|.......b.......|......b........|.....b.........|....bbbbb......|bbbb...........|..b............|.b.............|bbbb...........",
      "...............|.........bbbbbb|.............b.|............b..|...........b...|....bbbbb.b....|.......b.bbbbbb|......b........|.....b.........|....bbbbb......|bbbb...........|..b............|.b.............|bbbb...........",
    ].map { $0.split(separator: "|").map(String.init) },
  ]),
  "heart": Emoji(fps: 3, sizes: [
    7: [
      ".rr.rr.|rprrrrr|rrrrrrr|.rrrrr.|..rrr..|...r...",
      ".r.r.|rprrr|rrrrr|.rrr.|..r..",
      ".rr.rr.|rprrrrr|rrrrrrr|.rrrrr.|..rrr..|...r...",
      ".rr.rr.|rprrrrr|rrrrrrr|.rrrrr.|..rrr..|...r...",
    ].map { $0.split(separator: "|").map(String.init) },
    9: [
      ".rr...rr.|rrrr.rrrr|rpprrrrrr|rprrrrrrr|.rrrrrrr.|..rrrrr..|...rrr...|....r....",
      ".rr.rr.|rprrrrr|rrrrrrr|.rrrrr.|..rrr..|...r...",
      ".rr...rr.|rrrr.rrrr|rpprrrrrr|rprrrrrrr|.rrrrrrr.|..rrrrr..|...rrr...|....r....",
      ".rr...rr.|rrrr.rrrr|rpprrrrrr|rprrrrrrr|.rrrrrrr.|..rrrrr..|...rrr...|....r....",
    ].map { $0.split(separator: "|").map(String.init) },
    14: [
      "..rrr...rrr..|.rrrrr.rrrrr.|rrpprrrrrrrrr|rrprrrrrrrrrr|rrrrrrrrrrrrr|rrrrrrrrrrrrr|.rrrrrrrrrrr.|..rrrrrrrrr..|...rrrrrrr...|....rrrrr....|.....rrr.....|......r......",
      "..rr...rr..|.rrrr.rrrr.|rpprrrrrrrr|rprrrrrrrrr|rrrrrrrrrrr|.rrrrrrrrr.|..rrrrrrr..|...rrrrr...|....rrr....|.....r.....",
      "..rrr...rrr..|.rrrrr.rrrrr.|rrpprrrrrrrrr|rrprrrrrrrrrr|rrrrrrrrrrrrr|rrrrrrrrrrrrr|.rrrrrrrrrrr.|..rrrrrrrrr..|...rrrrrrr...|....rrrrr....|.....rrr.....|......r......",
      "..rrr...rrr..|.rrrrr.rrrrr.|rrpprrrrrrrrr|rrprrrrrrrrrr|rrrrrrrrrrrrr|rrrrrrrrrrrrr|.rrrrrrrrrrr.|..rrrrrrrrr..|...rrrrrrr...|....rrrrr....|.....rrr.....|......r......",
    ].map { $0.split(separator: "|").map(String.init) },
  ]),
  "wait": Emoji(fps: 3, sizes: [
    7: [
      "kkkkkkk|.kyyyk.|..kyk..|.......|..k.k..|.k...k.|kkkkkkk",
      "kkkkkkk|.k.y.k.|..kyk..|...y...|..k.k..|.k.y.k.|kkkkkkk",
      "kkkkkkk|.k...k.|..kyk..|...y...|..k.k..|.kyyyk.|kkkkkkk",
      "kkkkkkk|.k...k.|..k.k..|.......|..kyk..|.kyyyk.|kkkkkkk",
    ].map { $0.split(separator: "|").map(String.init) },
    9: [
      "kkkkkkk|.k...k.|.kyyyk.|.kyyyk.|..k.k..|.k...k.|.k...k.|.k...k.|kkkkkkk",
      "kkkkkkk|.k...k.|.k...k.|.kyyyk.|..kyk..|.k...k.|.k.y.k.|.kyyyk.|kkkkkkk",
      "kkkkkkk|.k...k.|.k...k.|.k.y.k.|..kyk..|.k...k.|.kyyyk.|.kyyyk.|kkkkkkk",
      "kkkkkkk|.k...k.|.k...k.|.k...k.|..k.k..|.k.y.k.|.kyyyk.|.kyyyk.|kkkkkkk",
    ].map { $0.split(separator: "|").map(String.init) },
    14: [
      "kkkkkkkkk|.k.....k.|.kyyyyyk.|.kyyyyyk.|.kyyyyyk.|..kyyyk..|...k.k...|...k.k...|..k...k..|.k.....k.|.k.....k.|.k.....k.|.k.....k.|kkkkkkkkk",
      "kkkkkkkkk|.k.....k.|.k.....k.|.kyyyyyk.|.kyyyyyk.|..kyyyk..|...kyk...|...k.k...|..k.y.k..|.k.....k.|.k..y..k.|.k.....k.|.kyyyyyk.|kkkkkkkkk",
      "kkkkkkkkk|.k.....k.|.k.....k.|.k.....k.|.kyyyyyk.|..kyyyk..|...kyk...|...kyk...|..k...k..|.k..y..k.|.k.....k.|.kyyyyyk.|.kyyyyyk.|kkkkkkkkk",
      "kkkkkkkkk|.k.....k.|.k.....k.|.k.....k.|.k.....k.|..k.y.k..|...k.k...|...k.k...|..k...k..|.k..y..k.|.k.yyy.k.|.kyyyyyk.|.kyyyyyk.|kkkkkkkkk",
    ].map { $0.split(separator: "|").map(String.init) },
  ]),
  "spark": Emoji(fps: 3, sizes: [
    7: [
      "...G...o.|...G..ooo|..GyG..o.|GGyyyGG..|..GyG....|...G.....|...G.....",
      ".........|...G...o.|...G.....|.GGyGG...|...G.....|...G.....|.........",
      "...G...o.|...G..ooo|..GyG..o.|GGyyyGG..|..GyG....|...G.....|...G.....",
      ".........|...G...o.|...G.....|.GGyGG...|...G.....|...G.....|.........",
    ].map { $0.split(separator: "|").map(String.init) },
    9: [
      "....G....o.|....G...ooo|...GyG...o.|..GyyyG....|GGyyyyyGG..|..GyyyG....|...GyG.....|....G......|....G......",
      "...........|....G....o.|....G......|...GyG.....|.GGyyyGG...|...GyG.....|....G......|....G......|...........",
      "....G....o.|....G...ooo|...GyG...o.|..GyyyG....|GGyyyyyGG..|..GyyyG....|...GyG.....|....G......|....G......",
      "...........|....G....o.|....G......|...GyG.....|.GGyyyGG...|...GyG.....|....G......|....G......|...........",
    ].map { $0.split(separator: "|").map(String.init) },
    14: [
      "............o.|......G....ooo|......G.....o.|.....GyG......|.....GyG......|....GyyyG.....|...GyyyyyG....|GGGyyyqyyyGGG.|...GyyyyyG....|....GyyyG.....|.....GyG......|.....GyG......|......G.......|......G.......",
      "..............|............o.|......G.......|......G.......|.....GyG......|....GyyyG.....|...GyyyyyG....|.GGyyyqyyyGG..|...GyyyyyG....|....GyyyG.....|.....GyG......|......G.......|......G.......|..............",
      "............o.|......G....ooo|......G.....o.|.....GyG......|.....GyG......|....GyyyG.....|...GyyyyyG....|GGGyyyqyyyGGG.|...GyyyyyG....|....GyyyG.....|.....GyG......|.....GyG......|......G.......|......G.......",
      "............o.|............o.|......G...oooo|......G.....o.|.....GyG....o.|....GyyyG.....|...GyyyyyG....|.GGyyyqyyyGG..|...GyyyyyG....|....GyyyG.....|.....GyG......|......G.......|......G.......|..............",
    ].map { $0.split(separator: "|").map(String.init) },
  ]),
  "party": Emoji(fps: 4, sizes: [
    7: [
      "........|.....r..|.k.....g|.kk.....|.krk....|kYkkk...|kk......",
      "....b.r.|........|.k......|.kk....g|.krk....|kYkkk...|kk......",
      "...v....|.......r|.k......|.kk.....|.krk....|kYkkk...|kk......",
      "........|........|.k....g.|.kk.....|.krk...v|kYkkk...|kk......",
    ].map { $0.split(separator: "|").map(String.init) },
    9: [
      "..........|..........|.......r..|..k......g|.kYk......|.kYYk.....|.krYYk....|kYkkk.....|kk........",
      "......b..g|........r.|..........|..k.......|.kYk......|.kYYk.....|.krYYk....|kYkkk.....|kk........",
      "....v.....|..........|.........r|..k....b..|.kYk......|.kYYk.....|.krYYk....|kYkkk.....|kk........",
      "..........|.....b....|..........|..k.......|.kYk....r.|.kYYk....v|.krYYk....|kYkkk.....|kk........",
    ].map { $0.split(separator: "|").map(String.init) },
    14: [
      ".........b.....|.........b.....|.............vv|..........rr...|...............|..kk...........|..kYk.......g..|..kYYk......g..|..krYYk........|.kYYrYYk.......|.kYYYrYYk......|.krYYkkkk......|kYkkk..........|kk.............",
      ".......bb....v.|...........r.v.|...........r...|...............|..........oo...|..kk.........gg|..kYk..........|..kYYk.........|..krYYk........|.kYYrYYk.......|.kYYYrYYk......|.krYYkkkk......|kYkkk..........|kk.............",
      "...............|......o........|......o..bb....|............rr.|...............|..kk...........|..kYk......v...|..kYYk.....v...|..krYYk......g.|.kYYrYYk.....g.|.kYYYrYYk......|.krYYkkkk......|kYkkk..........|kk.............",
      "...............|............b..|............b..|.......oo......|...............|..kk...........|..kYk........r.|..kYYk.......r.|..krYYk...vv...|.kYYrYYk.......|.kYYYrYYk..gg..|.krYYkkkk......|kYkkk..........|kk.............",
    ].map { $0.split(separator: "|").map(String.init) },
  ]),
  "sweat": Emoji(fps: 4, sizes: [
    7: [
      "..d..|..d..|.dBd.|dBBBd|dwBBd|.ddd.|.....",
      ".....|..d..|..d..|.dBd.|dBBBd|dwBBd|.ddd.",
      ".....|..d..|..d..|.dBd.|dBBBd|dwBBd|.ddd.",
      "..d..|..d..|.dBd.|dBBBd|dwBBd|.ddd.|.....",
    ].map { $0.split(separator: "|").map(String.init) },
    9: [
      "...d...|..dBd..|.dBBBd.|dBwBBBd|dBwBBBd|.dBBBd.|..ddd..|.......|.......",
      ".......|...d...|..dBd..|.dBBBd.|dBwBBBd|dBwBBBd|.dBBBd.|..ddd..|.......",
      ".......|.......|...d...|..dBd..|.dBBBd.|dBwBBBd|dBwBBBd|.dBBBd.|..ddd..",
      ".......|...d...|..dBd..|.dBBBd.|dBwBBBd|dBwBBBd|.dBBBd.|..ddd..|.......",
    ].map { $0.split(separator: "|").map(String.init) },
    14: [
      "...d...|..dBd..|.dBBBd.|dBwBBBd|dBwBBBd|dBBBBBd|.dBBBd.|..ddd..|.......|.......|.......|.......|.......|.......",
      ".......|.......|...d...|..dBd..|.dBBBd.|dBwBBBd|dBwBBBd|dBBBBBd|.dBBBd.|..ddd..|.......|.......|.......|.......",
      ".......|.......|.......|.......|...d...|..dBd..|.dBBBd.|dBwBBBd|dBwBBBd|dBBBBBd|.dBBBd.|..ddd..|.......|.......",
      ".......|.......|.......|.......|.......|.......|...d...|..dBd..|.dBBBd.|dBwBBBd|dBwBBBd|dBBBBBd|.dBBBd.|..ddd..",
    ].map { $0.split(separator: "|").map(String.init) },
  ]),
  "bulb": Emoji(fps: 2.5, sizes: [
    7: [
      "...GGG...|..GqqqG..|..GqqqG..|...GqG...|...GGG...|....G....|.........",
      "...GGG...|..GywyG..|..GyyyG..|...GyG...|...GGG...|....G....|.........",
      "y..GGG..y|..GywyG..|y.GyyyG.y|...GyG...|...GGG...|....G....|.........",
      "y..GGG..y|..GywyG..|y.GyyyG.y|...GyG...|...GGG...|....G....|.........",
    ].map { $0.split(separator: "|").map(String.init) },
    9: [
      "....GGG....|...GqqqG...|..GqqqqqG..|..GqqqqqG..|...GqqqG...|....GqG....|....GGG....|....GsG....|.....G.....",
      "....GGG....|...GyyyG...|..GywyyyG..|..GyyyyyG..|...GyyyG...|....GyG....|....GGG....|....GsG....|.....G.....",
      "y...GGG...y|...GyyyG...|..GywyyyG..|y.GyyyyyG.y|...GyyyG...|....GyG....|....GGG....|....GsG....|.....G.....",
      "y...GGG...y|...GyyyG...|..GywyyyG..|y.GyyyyyG.y|...GyyyG...|....GyG....|....GGG....|....GsG....|.....G.....",
    ].map { $0.split(separator: "|").map(String.init) },
    14: [
      ".....GGGGG.....|....GqqqqqG....|...GqqqqqqqG...|...GqqqqqqqG...|...GqqqqqqqG...|...GqqqqqqqG...|....GqqqqqG....|.....GqqqG.....|.....GqqqG.....|.....GGGGG.....|.....GsssG.....|.....GGGGG.....|......GsG......|.......G.......",
      ".....GGGGG.....|....GyyyyyG....|...GyywyyyyG...|...GywyyyyyG...|...GyyyyyyyG...|...GyyyyyyyG...|....GyyyyyG....|.....GyyyG.....|.....GyyyG.....|.....GGGGG.....|.....GsssG.....|.....GGGGG.....|......GsG......|.......G.......",
      ".....GGGGG.....|y...GyyyyyG...y|.y.GyywyyyyG.y.|...GywyyyyyG...|...GyyyyyyyG...|yy.GyyyyyyyG.yy|....GyyyyyG....|.....GyyyG.....|.....GyyyG.....|.....GGGGG.....|.....GsssG.....|.....GGGGG.....|......GsG......|.......G.......",
      ".....GGGGG.....|y...GyyyyyG...y|.y.GyywyyyyG.y.|...GywyyyyyG...|...GyyyyyyyG...|yy.GyyyyyyyG.yy|....GyyyyyG....|.....GyyyG.....|.....GyyyG.....|.....GGGGG.....|.....GsssG.....|.....GGGGG.....|......GsG......|.......G.......",
    ].map { $0.split(separator: "|").map(String.init) },
  ]),
  "smile": Emoji(fps: 2, sizes: [
    7: [
      "..GGG..|.GyyyG.|GykykyG|GykykyG|GyykyyG|.GyyyG.|..GGG..",
      "..GGG..|.GyyyG.|GykykyG|GykykyG|GyykyyG|.GyyyG.|..GGG..",
      "..GGG..|.GyyyG.|GyyyyyG|GkkykkG|GyykyyG|.GyyyG.|..GGG..",
      "..GGG..|.GyyyG.|GykykyG|GykykyG|GyykyyG|.GyyyG.|..GGG..",
    ].map { $0.split(separator: "|").map(String.init) },
    9: [
      "..GGGGG..|.GyyyyyG.|GyyyyyyyG|GykyyykyG|GykyyykyG|GCyyyyyCG|GyyykkyyG|.GyyyyyG.|..GGGGG..",
      "..GGGGG..|.GyyyyyG.|GyyyyyyyG|GykyyykyG|GykyyykyG|GCyyyyyCG|GyyykkyyG|.GyyyyyG.|..GGGGG..",
      "..GGGGG..|.GyyyyyG.|GyyyyyyyG|GyyyyyyyG|GkkyyykkG|GCyyyyyCG|GyyykkyyG|.GyyyyyG.|..GGGGG..",
      "..GGGGG..|.GyyyyyG.|GyyyyyyyG|GykyyykyG|GykyyykyG|GCyyyyyCG|GyyykkyyG|.GyyyyyG.|..GGGGG..",
    ].map { $0.split(separator: "|").map(String.init) },
    14: [
      "....GGGGG....|..GGyyyyyGG..|.GyyyyyyyyyG.|.GyyyyyyyyyG.|GyyyyyyyyyyyG|GyykyyyykyyyG|GyykyyyykyyyG|GCCyyyyyyyCCG|GyyyykkyyyyyG|.GyyyyyyyyyG.|.GyyyyyyyyyG.|..GGyyyyyGG..|....GGGGG....",
      "....GGGGG....|..GGyyyyyGG..|.GyyyyyyyyyG.|.GyyyyyyyyyG.|GyyyyyyyyyyyG|GyykyyyykyyyG|GyykyyyykyyyG|GCCyyyyyyyCCG|GyyyykkyyyyyG|.GyyyyyyyyyG.|.GyyyyyyyyyG.|..GGyyyyyGG..|....GGGGG....",
      "....GGGGG....|..GGyyyyyGG..|.GyyyyyyyyyG.|.GyyyyyyyyyG.|GyyyyyyyyyyyG|GyyyyyyyyyyyG|GykkyyyykkyyG|GCCyyyyyyyCCG|GyyyykkyyyyyG|.GyyyyyyyyyG.|.GyyyyyyyyyG.|..GGyyyyyGG..|....GGGGG....",
      "....GGGGG....|..GGyyyyyGG..|.GyyyyyyyyyG.|.GyyyyyyyyyG.|GyyyyyyyyyyyG|GyykyyyykyyyG|GyykyyyykyyyG|GCCyyyyyyyCCG|GyyyykkyyyyyG|.GyyyyyyyyyG.|.GyyyyyyyyyG.|..GGyyyyyGG..|....GGGGG....",
    ].map { $0.split(separator: "|").map(String.init) },
  ]),
  "search": Emoji(fps: 3, sizes: [
    7: [
      ".kkk...|kwwlk..|kwllk..|.kkkn..|....nn.|.....nn|......n",
      ".kkk...|klwwk..|kwwwk..|.kkkn..|....nn.|.....nn|......n",
      ".kkk...|kllwk..|klwlk..|.kkkn..|....nn.|.....nn|......n",
      ".kkk...|klllk..|klllk..|.kkkn..|....nn.|.....nn|......n",
    ].map { $0.split(separator: "|").map(String.init) },
    9: [
      "..kkk....|.kwllk...|kwllllk..|kllllk...|.klllkn..|..kkknn..|.....nnn.|......nnn|.......nn",
      "..kkk....|.klwwk...|klwwllk..|kwwllk...|.klllkn..|..kkknn..|.....nnn.|......nnn|.......nn",
      "..kkk....|.klllk...|klllwwk..|kllwwk...|.kwwlkn..|..kkknn..|.....nnn.|......nnn|.......nn",
      "..kkk....|.klllk...|klllllk..|kllllk...|.klllkn..|..kkknn..|.....nnn.|......nnn|.......nn",
    ].map { $0.split(separator: "|").map(String.init) },
    14: [
      "..kkkkk.....|.kwllllk....|kwllllllk...|klllllllk...|klllllllk...|klllllllk...|klllllllk...|.klllllkn...|..kkkkknn...|.......nnn..|........nnn.|.........nnn|..........nn",
      "..kkkkk.....|.klwwllk....|klwwllllk...|kwwlllllk...|kwllllllk...|klllllllk...|klllllllk...|.klllllkn...|..kkkkknn...|.......nnn..|........nnn.|.........nnn|..........nn",
      "..kkkkk.....|.klllwwk....|klllwwllk...|kllwwlllk...|klwwllllk...|kwwlllllk...|kwllllllk...|.klllllkn...|..kkkkknn...|.......nnn..|........nnn.|.........nnn|..........nn",
      "..kkkkk.....|.klllllk....|klllllllk...|klllllllk...|klllllllk...|klllllllk...|klllllllk...|.klllllkn...|..kkkkknn...|.......nnn..|........nnn.|.........nnn|..........nn",
    ].map { $0.split(separator: "|").map(String.init) },
  ]),
  "pencil": Emoji(fps: 4, sizes: [
    7: [
      "......pp..|.....yy...|....yy....|...yy.....|..nn......|.k........|..........",
      ".......pp.|......yy..|.....yy...|....yy....|...nn.....|..k.......|.k........",
      "........pp|.......yy.|......yy..|.....yy...|....nn....|...k......|.kk.......",
      "......pp..|.....yy...|....yy....|...yy.....|..nn......|.k........|..........",
    ].map { $0.split(separator: "|").map(String.init) },
    9: [
      "........pp..|.......pp...|......yy....|.....yy.....|....yy......|...yy.......|..nn........|.k..........|............",
      ".........pp.|........pp..|.......yy...|......yy....|.....yy.....|....yy......|...nn.......|..k.........|.k..........",
      "..........pp|.........pp.|........yy..|.......yy...|......yy....|.....yy.....|....nn......|...k........|.kk.........",
      "........pp..|.......pp...|......yy....|.....yy.....|....yy......|...yy.......|..nn........|.k..........|............",
    ].map { $0.split(separator: "|").map(String.init) },
    14: [
      "...........ppp...|..........ypp....|.........yyy.....|........yyy......|.......yyy.......|......yyy........|.....yyy.........|....yyy..........|...nyy...........|..nnn............|..nn.............|.k...............|.................|.................",
      "............ppp..|...........ypp...|..........yyy....|.........yyy.....|........yyy......|.......yyy.......|......yyy........|.....yyy.........|....nyy..........|...nnn...........|...nn............|..k..............|.k...............|.................",
      ".............ppp.|............ypp..|...........yyy...|..........yyy....|.........yyy.....|........yyy......|.......yyy.......|......yyy........|.....nyy.........|....nnn..........|....nn...........|...k.............|.kk..............|.................",
      "..............ppp|.............ypp.|............yyy..|...........yyy...|..........yyy....|.........yyy.....|........yyy......|.......yyy.......|......nyy........|.....nnn.........|.....nn..........|....k............|.kkk.............|.................",
    ].map { $0.split(separator: "|").map(String.init) },
  ]),
  "anger": Emoji(fps: 3, sizes: [
    7: [
      "RR.RR|R...R|.....|R...R|RR.RR",
      "R.R|...|R.R",
      "RR.RR|R...R|.....|R...R|RR.RR",
      "RR.RR|R...R|.....|R...R|RR.RR",
    ].map { $0.split(separator: "|").map(String.init) },
    9: [
      "..R...R..|...R.R...|R..R.R..R|.RRR.RRR.|.........|.RRR.RRR.|R..R.R..R|...R.R...|..R...R..",
      ".R...R.|R.R.R.R|.RR.RR.|.......|.RR.RR.|R.R.R.R|.R...R.",
      "..R...R..|...R.R...|R..R.R..R|.RRR.RRR.|.........|.RRR.RRR.|R..R.R..R|...R.R...|..R...R..",
      "..R...R..|...R.R...|R..R.R..R|.RRR.RRR.|.........|.RRR.RRR.|R..R.R..R|...R.R...|..R...R..",
    ].map { $0.split(separator: "|").map(String.init) },
    14: [
      "...R...R...|...R...R...|...R...R...|RRRR...RRRR|...........|...........|...........|RRRR...RRRR|...R...R...|...R...R...|...R...R...",
      "....R.R....|....R.R....|RRRRR.RRRRR|...........|RRRRR.RRRRR|....R.R....|....R.R....",
      "...R...R...|...R...R...|...R...R...|RRRR...RRRR|...........|...........|...........|RRRR...RRRR|...R...R...|...R...R...|...R...R...",
      "...R...R...|...R...R...|...R...R...|RRRR...RRRR|...........|...........|...........|RRRR...RRRR|...R...R...|...R...R...|...R...R...",
    ].map { $0.split(separator: "|").map(String.init) },
  ]),
  "buddy": Emoji(fps: 2, sizes: [
    7: [
      "..GGG..|.GyyyG.|GykykyG|GykykyG|GyykyyG|.GyyyG.|..GGG..",
      "..GGG..|.GyyyG.|GykykyG|GykykyG|GyykyyG|.GyyyG.|..GGG..",
      "..GGG..|.GyyyG.|GyyyyyG|GkkykkG|GyykyyG|.GyyyG.|..GGG..",
      "..GGG..|.GyyyG.|GykykyG|GykykyG|GyykyyG|.GyyyG.|..GGG..",
    ].map { $0.split(separator: "|").map(String.init) },
    9: [
      "..GGGGG..|.GyyyyyG.|GyyyyyyyG|GykyyykyG|GykyyykyG|GCyyyyyCG|GyyykkyyG|.GyyyyyG.|..GGGGG..",
      "..GGGGG..|.GyyyyyG.|GyyyyyyyG|GykyyykyG|GykyyykyG|GCyyyyyCG|GyyykkyyG|.GyyyyyG.|..GGGGG..",
      "..GGGGG..|.GyyyyyG.|GyyyyyyyG|GyyyyyyyG|GkkyyykkG|GCyyyyyCG|GyyykkyyG|.GyyyyyG.|..GGGGG..",
      "..GGGGG..|.GyyyyyG.|GyyyyyyyG|GykyyykyG|GykyyykyG|GCyyyyyCG|GyyykkyyG|.GyyyyyG.|..GGGGG..",
    ].map { $0.split(separator: "|").map(String.init) },
    14: [
      "....GGGGG....|..GGyyyyyGG..|.GyyyyyyyyyG.|.GyyyyyyyyyG.|GyyyyyyyyyyyG|GyykyyyykyyyG|GyykyyyykyyyG|GCCyyyyyyyCCG|GyyyykkyyyyyG|.GyyyyyyyyyG.|.GyyyyyyyyyG.|..GGyyyyyGG..|....GGGGG....",
      "....GGGGG....|..GGyyyyyGG..|.GyyyyyyyyyG.|.GyyyyyyyyyG.|GyyyyyyyyyyyG|GyykyyyykyyyG|GyykyyyykyyyG|GCCyyyyyyyCCG|GyyyykkyyyyyG|.GyyyyyyyyyG.|.GyyyyyyyyyG.|..GGyyyyyGG..|....GGGGG....",
      "....GGGGG....|..GGyyyyyGG..|.GyyyyyyyyyG.|.GyyyyyyyyyG.|GyyyyyyyyyyyG|GyyyyyyyyyyyG|GykkyyyykkyyG|GCCyyyyyyyCCG|GyyyykkyyyyyG|.GyyyyyyyyyG.|.GyyyyyyyyyG.|..GGyyyyyGG..|....GGGGG....",
      "....GGGGG....|..GGyyyyyGG..|.GyyyyyyyyyG.|.GyyyyyyyyyG.|GyyyyyyyyyyyG|GyykyyyykyyyG|GyykyyyykyyyG|GCCyyyyyyyCCG|GyyyykkyyyyyG|.GyyyyyyyyyG.|.GyyyyyyyyyG.|..GGyyyyyGG..|....GGGGG....",
    ].map { $0.split(separator: "|").map(String.init) },
  ]),
]
