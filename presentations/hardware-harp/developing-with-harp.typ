#set document(title: "Developing with Harp", author: ("Artur Silva", "Bruno Cruz", "Gonçalo Lopes", "Shawn Olsen"))
#set page(width: 960pt, height: 540pt, margin: 0pt)
#set text(font: "Segoe UI", size: 16pt)
#set par(leading: .45em)

#let harp-blue = rgb("#029fe3")
#let heading-blue = rgb("#07577e")
#let pale-blue = rgb("#e5f4fa")
#let navy = rgb("#0b2638")
#let paper = rgb("#fdfdfd")
#let terminal = rgb("#1e1e1e")

#let at(x, y, body) = place(top + left, dx: x, dy: y, body)
#let slide(body, dark: false) = context {
  let foreground = if dark { navy } else { black }
  at(0pt, 0pt, rect(width: 9pt, height: 540pt, fill: harp-blue, stroke: none))
  at(63pt, 509pt, text(11pt, weight: "bold", fill: foreground)[Bonsai Conference 2026])
  set text(fill: foreground)
  body
}
#let heading(body) = at(63pt, 54pt, text(32pt, weight: "bold", body))
#let panel(width, height, body, radius: 26pt) = block(
  width: width, height: height, radius: radius, fill: pale-blue, inset: 16pt, body,
)
#let card(label, name, description) = panel(262pt, 230pt, [
  #text(12pt, weight: "semibold", label)
  #v(14pt)
  #text(21pt, weight: "bold", name)
  #v(14pt)
  #description
], radius: 35pt)
#let label(body) = text(21pt, weight: "bold", fill: heading-blue, body)
#let code-panel(width, size, language, snippet) = block(
  width: width, fill: terminal, radius: 3pt, inset: 9pt,
  {
    set raw(theme: "typst-assets/harp-code.tmTheme")
    text(size: size, fill: rgb("#E7F1FA"), raw(snippet, lang: language, block: true))
  },
)
#let cli-word(word) = {
  let color = if word == "dotnet" { heading-blue }
    else if word in ("tool", "install", "generate", "interface", "documentation", "list", "update", "verify") { rgb("#703B86") }
    else if word.ends-with(".yml") { rgb("#A14925") }
    else { rgb("#1E624F") }
  text(fill: color, word)
}
#let shell(snippet) = block[
  #set text(font: "DejaVu Sans Mono", size: 15pt)
  #snippet.split("\n").map(line => line.split(" ").map(cli-word).join([#h(.6em)])).join(linebreak())
]
#let artwork(name, width, height, alt) = image(
  "typst-assets/" + name, width: width, height: height, fit: "contain", alt: alt,
)
#let workflow(width) = artwork(
  "bonsai-workflow.svg", width, 45pt, "Bonsai workflow: Hobgoblin, AnalogData, AnalogInput0",
)
#let toolkit = artwork("toolkit-package.png", 238pt, 98pt, "Harp.Toolkit NuGet package")

#let yaml-example = "device: Hobgoblin
whoAmI: 123
firmwareVersion: \"0.2\"
hardwareTargets: \"1.0\"
registers:
  DigitalInputState:
    address: 32
    type: U8
    access: Event
    maskType: DigitalInputs
    description: Reflects the state ..."

#let csharp-example = "using Harp.Hobgoblin;

using var device = await Device.CreateAsync(\"COM3\");
var analog = await device.ReadAnalogDataAsync();"

#let python-example = "from harp.serial import open_device
from harp.device import hobgoblin

with open_device(hobgoblin, port=\"COM3\") as device:
    device.read(hobgoblin.AnalogData).payload"

#let dataset-example = "from harp import data
from harp.device import hobgoblin

reader = data.open_dataset(
    \"./session.harp\",
    hobgoblin
)

analog = reader.read(hobgoblin.AnalogData)
print(analog.head())"

#slide[
  #at(63pt, 169pt, text(51pt, weight: "bold")[Developing with Harp])
  #at(63pt, 249pt, text(22pt)[Artur Silva #linebreak() Bruno Cruz #linebreak() Gonçalo Lopes #linebreak() Shawn Olsen])
]

#pagebreak()
#let toc-part(number, title, items) = panel(262pt, 270pt, [
  #text(12pt, weight: "semibold")[PART #number]
  #v(6pt)
  #text(21pt, weight: "bold", title)
  #v(8pt)
  #set text(14.5pt)
  #set list(spacing: 8pt)
  #items
], radius: 26pt)
#slide[
  #heading[Outline]
  #at(63pt, 118pt, panel(835pt, 80pt, [
    #text(12pt, weight: "semibold")[PART 0]
    #v(2pt)
    #text(21pt, weight: "bold")[Intro to Harp]
  ], radius: 26pt))
  #at(63pt, 210pt, toc-part("1", "Building for Harp", [
    - Harp.Toolkit
    - Generating firmware, Python and C\# interfaces
    - Verifying compliance
    - Harp Regulator (GUI apps)
    - Protocol & ecosystem v2
    - Unified releases / CI-CD
  ]))
  #at(349.5pt, 210pt, toc-part("2", "Resources & documentation", [
    - New website
    - Device's documentation
    - Generating documentation with AI
  ]))
  #at(636pt, 210pt, toc-part("3", "Harp sneak peek", [
    - Harp Toolkit Web
    - Packaged file format
    - Extended messages
  ]))
]

#pagebreak()
#slide[
  #heading[From conception to deployment]
  #at(63pt, 145pt, card("DESIGN", "Hardware templates", [
    Validated templates with protocol, synchronization and device contract ready to build on.
  ]))
  #at(349.5pt, 145pt, card("DESCRIBE, GENERATE & VERIFY", "Code generation", [
    A single specification is used to deterministically generate software clients and to verify device behavior.
  ]))
  #at(636pt, 145pt, card("DEPLOY", "CI/CD", [
    Releases and documentation in one place and up to date.
  ]))
]

#pagebreak()
// Keep every panel anchored so advancing the PDF reveals only the next output.
#let schema-slide(stage) = slide[
  #heading[One device specification to rule them all!]
  #at(377pt, 177pt, block(width: 251pt)[
    #align(center, text(22pt, weight: "bold")[device.yml])
    #v(12pt)
    #code-panel(251pt, 10pt, "yaml", yaml-example)
  ])
  #if stage >= 1 [
    #at(348pt, 261pt, text(23pt, fill: heading-blue)[←])
    #at(63pt, 123pt, panel(282pt, 361pt, [
      #align(center, text(21pt, weight: "bold")[Device])
      #text(14pt)[Bonsai]
      #workflow(171pt)
      #text(14pt, "C#")
      #code-panel(250pt, 7.5pt, "cs", csharp-example)
      #v(4pt)
      #text(14pt)[Python]
      #code-panel(250pt, 8.5pt, "python", python-example)
    ]))
  ]
  #if stage >= 2 [
    #at(628pt, 191pt, text(21pt, fill: heading-blue)[↗])
    #at(647pt, 123pt, panel(251pt, 174pt, [
      #align(center, text(21pt, weight: "bold")[Data])
      #code-panel(219pt, 7.7pt, "python", dataset-example)
    ]))
  ]
  #if stage >= 3 [
    #at(628pt, 340pt, text(21pt, fill: heading-blue)[↘])
    #at(647pt, 315pt, panel(251pt, 169pt, [
      #align(center, text(21pt, weight: "bold")[Documentation])
      #artwork("hobgoblin-docs.png", 219pt, 113pt, "Generated Hobgoblin register reference")
    ]))
  ]
]

#let schema-stages = if sys.inputs.at("builds", default: "true") == "false" { (3,) } else { range(4) }
#for (index, stage) in schema-stages.enumerate() {
  if index > 0 { pagebreak() }
  schema-slide(stage)
}

#pagebreak()
#let py-card(name, description, size, snippet, extra: none) = panel(262pt, 375pt, [
  #text(21pt, weight: "bold", name)
  #v(6pt)
  #text(13pt, description)
  #v(8pt)
  #code-panel(230pt, size, "python", snippet)
  #extra
], radius: 26pt)
// Mock of `df.head(5)` for Hobgoblin AnalogData (address 37, U16 x3, 12-bit ADC).
#let analog-head = block(width: 230pt, fill: paper, radius: 3pt, inset: 6pt, {
  set text(7pt, font: "DejaVu Sans Mono")
  table(
    columns: (auto, 1fr, 1fr, 1fr),
    stroke: none,
    inset: (x: 1pt, y: 1.5pt),
    column-gutter: 5pt,
    align: (left, right, right, right),
    table.header([*Time*], [*analog_input0*], [*analog_input1*], [*analog_input2*]),
    table.hline(stroke: .5pt + heading-blue),
    ..("1024.000992", "2051", "1210", "387",
       "1024.001992", "2049", "1214", "390",
       "1024.002992", "2054", "1209", "385",
       "1024.003992", "2050", "1212", "388",
       "1024.004992", "2052", "1211", "391").map(c => [#c]),
  )
})
#slide[
  #heading[The generated Python interface]
  // Simplified from the generated harp.device.hobgoblin module (Field converters and ClassVar hints omitted).
  #at(63pt, 118pt, py-card("Register models", [
    Every register in #cli-word("device.yml") becomes a typed class in a device module.
  ], 9pt, "class AnalogDataPayload(
    StructPayload[np.uint16],
    length=3,
):
    analog_input0: np.uint16
    analog_input1: np.uint16
    analog_input2: np.uint16

class AnalogData(
    RegisterBase[AnalogDataPayload]
):
    address = 37
    payload_type = PayloadType.U16
    payload_class = AnalogDataPayload"))
  #at(349.5pt, 118pt, py-card("Talk with devices", [
    Open the device by its module, then read and write registers.
  ], 9pt, "from harp.serial import open_device
from harp.device import hobgoblin

with open_device(
    hobgoblin, port=\"COM3\"
) as device:
    # read a register
    data = device.read(
        hobgoblin.AnalogData
    ).payload

    # write a register
    device.write(
        hobgoblin.DigitalOutputSet,
        hobgoblin.DigitalOutputs.GP15,
    )"))
  #at(636pt, 118pt, py-card("Read recordings", [
    Load recorded registers straight into pandas.
  ], 9pt, "from harp import data
from harp.device import hobgoblin

reader = data.open_dataset(
    \"session.harp\", hobgoblin
)
df = reader.read(
    hobgoblin.AnalogData
)
df.head(5)", extra: [#v(6pt) #analog-head]))
]

#pagebreak()
#slide[
  #heading[#emph[Harp.Toolkit] automates the generation process]
  #at(63pt, 157pt, label[1  Install])
  #at(200pt, 124pt, toolkit)
  #at(459pt, 162pt, shell("dotnet tool install harp.toolkit"))

  #at(63pt, 282pt, label[2  Run])
  #at(200pt, 267pt, shell("dotnet harp.toolkit generate interface csharp
dotnet harp.toolkit generate interface python
dotnet harp.toolkit generate documentation docfx device.yml"))

  #at(63pt, 396pt, label[3  Use])
  #at(200pt, 368pt, code-panel(331pt, 11pt, "python", python-example))
  #at(573pt, 368pt, block(width: 201pt, height: 82pt, fill: rgb("#f7f7f7"), inset: 10pt)[
    #align(center + horizon, workflow(181pt))
  ])
]

#pagebreak()
#slide(dark: true)[#heading[demo]]

#pagebreak()
#let command(name, detail: none) = block(width: 204pt)[
  #align(center)[
    #text(font: "DejaVu Sans Mono", size: 19pt, style: "italic", cli-word(name))
    #if detail != none { v(4pt); text(13pt, detail) }
  ]
]
#slide[
  #heading[Harp.Toolkit as the entry-point for devtools]
  #at(361pt, 238pt, toolkit)
  #at(119pt, 206pt, command("list", detail: [List the Harp devices connected to this computer]))
  #at(119pt, 375pt, command("generate", detail: [Generate interfaces and docs from #text(font: "DejaVu Sans Mono", cli-word("device.yml"))]))
  #at(637pt, 206pt, command("update", detail: [Update a device to a newer firmware version]))
  #at(637pt, 375pt, command("verify", detail: [Checks device conformance to the Harp specification]))
]

#pagebreak()
#slide(dark: true)[#heading[demo]]

#pagebreak()
// The release flow links to the published outputs and the upstream Actions graph.
#let release-row(destination, artifact, url, interface-metadata: false) = block(
  width: 345pt, height: 53pt, fill: pale-blue, radius: 9pt,
  inset: (x: 14pt, y: 7pt),
)[
  #link(url, text(13pt, weight: "bold", fill: heading-blue, destination))
  #linebreak()
  #text(14pt, artifact)
  #if interface-metadata [
    #linebreak()
    #text(11pt, fill: heading-blue)[• Carries version metadata and interface SHA]
  ]
]
#let release-node(width, title, body) = block(
  width: width, height: 206pt, fill: pale-blue, radius: 12pt,
  inset: 14pt,
)[
  #text(19pt, weight: "bold", fill: heading-blue, title)
  #v(9pt)
  #text(15pt, body)
]
#slide[
  #heading[Unified, automated releases keep everything in sync]

  #at(63pt, 160pt, release-node(176pt, [Hobgoblin v0.3.0], [
    Create the v0.3.0 tag from one commit with firmware, #cli-word("device.yml") and docs
  ]))
  #at(247pt, 247pt, text(27pt, fill: heading-blue)[→])

  #at(280pt, 160pt, release-node(211pt, [GitHub Actions], [
    - Updates #cli-word("device.yml") version metadata and calculates interface SHA
    - Builds Pico firmware, generates Bonsai and Python interfaces, and builds docs
  ]))
  #at(280pt, 377pt, link(
    "https://github.com/harp-tech/device.hobgoblin/actions/runs/43671735946",
    text(14pt, weight: "bold", fill: heading-blue)[Open workflow run ↗],
  ))
  #at(506pt, 247pt, text(27pt, fill: heading-blue)[→])

  #at(551pt, 115pt, [
    #release-row("FIRMWARE RELEASE", [#raw("Hobgoblin-fw0.3-harp2.0-hw1.0-ass0.uf2")], "https://github.com/harp-tech/device.hobgoblin/releases", interface-metadata: true)
    #release-row("C#/BONSAI TO NUGET", [#raw("Harp.Hobgoblin") 0.3.0], "https://www.nuget.org/packages/Harp.Hobgoblin/", interface-metadata: true)
    #release-row("PYTHON TO PYPI", [#raw("harp-hobgoblin") 0.3.0], "https://pypi.org/project/harp-hobgoblin/", interface-metadata: true)
    #release-row("DOCS IN DOCFX", [Hobgoblin docs 0.3.0], "https://harp-tech.org/device.hobgoblin/")
    #release-row("GITHUB RELEASE WITH ALL ARTIFACTS", [#raw("hobgoblin-0.3.0") · tag #raw("v0.3.0")], "https://github.com/harp-tech/device.hobgoblin/releases")
  ])
]

#pagebreak()
#slide[
  #heading[Harp Toolkit in the browser]
  #at(63pt, 127pt, text(23pt)[A browser wrapper around #strong[Harp.Toolkit].])

  #at(63pt, 194pt, panel(835pt, 177pt, [
    #label[Major features]
    #v(10pt)
    - Run Harp.Toolkit in the browser with WebAssembly (WASM)
    - Generate device interfaces from #raw("device.yml")
    - Connect to devices via Web Serial and WebUSB
    - Update firmware on supported devices
  ], radius: 14pt))
  #at(63pt, 385pt, link(
    "https://harp-tech.org/harp.toolkit-web/",
    text(21pt, weight: "bold", fill: heading-blue)[Open Harp Toolkit Web →],
  ))
]

#let format-tree(title, tree, caption) = panel(395pt, 190pt, [
  #label(title)
  #v(8pt)
  #block(width: 100%, inset: 9pt, radius: 5pt, fill: paper)[
    #text(12pt, fill: heading-blue, raw(tree, block: true))
  ]
  #v(5pt)
  #text(14pt, caption)
], radius: 14pt)

#pagebreak()
#slide[
  #heading[Improve the harp file format]
  #at(63pt, 117pt, text(21pt)[Record into a folder. Pack it into one #raw(".harp") ZIP after recording.])
  #at(63pt, 146pt, text(14pt, fill: heading-blue)[
    Example queries · All data from 10–20 s · #raw("AnalogData") from 60–65 s
  ])

  #at(63pt, 171pt, format-tree([Today · Recording folder], "session.harp/
├── device.yml
├── Hobgoblin_32.bin
└── Hobgoblin_37.bin", [
    One binary file per register. The writer records here as it does today.
  ]))
  #at(467pt, 275pt, text(27pt, fill: heading-blue)[→])
  #at(503pt, 171pt, format-tree([Draft · Packed recording], "session.harp  (ZIP)
├── device.yml
├── Hobgoblin_32.bin
└── Hobgoblin_37.bin", [
    Same files and bytes inside. The index travels in the ZIP central directory.
  ]))

  #at(63pt, 370pt, block(width: 395pt, height: 127pt, fill: pale-blue, radius: 9pt, inset: 11pt)[
    #text(14pt, weight: "bold", fill: heading-blue)[S3 read benchmark]
    #linebreak()
    #text(11pt)[15 synthetic registers · sequential reads]
    #v(6pt)
    #table(
      columns: (1fr, auto, auto),
      inset: (x: 5pt, y: 2pt),
      stroke: none,
      align: (left, right, right),
      ..([*Query*], [*Folder*], [*Stored ZIP*],
        [1,000 rows per register in a time window], [30.6 s], [10.1 s],
        [Window after the recording ends], [31.0 s], [0.15 s],
        [Open and inspect all register ranges], [46 requests], [1 request])
        .map(cell => text(10.5pt, cell)),
    )
  ])
  #at(503pt, 370pt, block(width: 395pt, height: 127pt, fill: pale-blue, radius: 9pt, inset: 11pt)[
    #text(14pt, weight: "bold", fill: heading-blue)[Example ZIP metadata]
    #linebreak()
    #text(12pt)[Archive version · #raw("{\"harp\": 1}", lang: "json")]
    #linebreak()
    #text(12pt)[Entry for #raw("Hobgoblin_37.bin")]
    #text(11pt, raw("{\"stride\": 18, \"rows\": 30000,
 \"tmin\": 0.0, \"tmax\": 29.999, \"monotonic\": true}", lang: "json", block: true))
    #text(11pt, fill: heading-blue)[#link("https://pkware.cachefly.net/webdocs/casestudies/APPNOTE.TXT")[ZIP APPNOTE] · #link("https://github.com/harp-tech/protocol/issues/251")[Draft proposal]]
  ])
]

#pagebreak()
#slide[
  #heading[Extended & variable length messages]

  #at(63pt, 165pt, panel(835pt, 92pt, [
    #label[Regular frame · Unchanged]
    #v(6pt)
    8-bit length · Up to 254 bytes of payload before optional timestamp overhead · 8-bit checksum
  ], radius: 11pt))
  #at(63pt, 274pt, panel(835pt, 106pt, [
    #label[Extended frame · Opt in with the ExtendedLength flag]
    #v(6pt)
    32-bit length · Just under 4 GiB of payload after frame overhead · CRC-32
  ], radius: 11pt))
  #at(63pt, 398pt, text(17pt)[
    - Larger messages for waveforms, file transfers, and image frames
    - Variable-length messages for text payloads, such as JSON
  ])
  #at(63pt, 474pt, link("https://github.com/harp-tech/protocol/issues/218", text(14pt, fill: heading-blue)[Read the ExtendedLength proposal]))
]
