---
marp: true
theme: bonsai
paginate: true
size: 16:9
---

<!-- _class: title -->
<!-- _paginate: false -->

<div class="brand-logos"><img class="logo" src="../assets/images/bonsai.svg" alt="Bonsai logo"><img class="harp-logo" src="harp-logo.svg" alt="Harp logo"></div>

# Harp: from device description to data

Bonsai Developer Conference 2026 · Lisbon · 9 December

---

<!-- _class: logo-corner -->

# The promise

One device description. A shared protocol. Interfaces from hardware to analysis.

> What should be easier for a lab building or using a Harp device?

---

# Today’s route

1. The ecosystem and generated interfaces
2. Protocol v2 and device releases
3. Verification, configuration, and firmware updates
4. Documentation and Python data access
5. What comes next

---

<!-- _class: divider -->

# One description, many interfaces

Device YAML → firmware · Bonsai · Python · data packaging

---

<!-- _class: code -->

# Generated interfaces

Use the [Behavior device schema](https://github.com/harp-tech/device.behavior/blob/main/device.yml) as a concrete example:

```yaml
device: Behavior
whoAmI: 1216
registers:
  DigitalInputState:
    address: 32
    access: Event
    type: U8
```

Name, address, access mode, and payload type travel together.

---

<!-- _class: code -->

# Generate from `device.yml`

```bash
dotnet harp.toolkit generate interface csharp
dotnet harp.toolkit generate interface python
dotnet harp.toolkit generate documentation docfx \
  device.yml -o artifacts/docs/registers
```

The .NET interface supplies typed Bonsai operators. Firmware headers can also be generated for the ATxmega core. Device behavior remains hand written.

---

<!-- _class: demo -->

<!-- _class: code demo -->

# Change one register

1. Edit a register in a prepared `device.yml` branch.
2. Regenerate .NET and Python interfaces.
3. Inspect the diff and use the register in Bonsai.

```bash
dotnet harp.toolkit generate interface csharp
dotnet harp.toolkit generate interface python
git diff
```

_Demo setup: device, known-good YAML, generation command, backup output._

---

# Bonsai: from device to event

```text
Behavior Device → DigitalInputState → Parse → Visualizer
                 └───────────────→ FileWriter
```

The device-specific `Device` operator checks `WhoAmI`. Register operators select and parse messages. Open an [actual Bonsai workflow](examples/heartbeat.bonsai) to show the underlying `.bonsai` format.

---

<!-- _class: divider -->

# A protocol that can evolve

What v2 adds, and why it matters to device users and authors.

---

<!-- _class: code -->

# Protocol v2

The [core schema](https://github.com/harp-tech/protocol/blob/main/schema/core.yml) defines:

```yaml
Heartbeat:
  address: 18
  type: U16
  read: true
  event: true
Version:
  address: 19
  type: U8
  length: 32
  read: true
```

**Live:** enable heartbeat and watch the status arrive once per second. `Version` reports protocol, firmware, and hardware information.

---

<!-- _class: code -->

# Heartbeat in Bonsai

The [example workflow](examples/heartbeat.bonsai) configures the device with:

```xml
<harp:Heartbeat>Enabled</harp:Heartbeat>
<harp:PortName>COMx</harp:PortName>
```

For a v2 demo, replace its `TimestampSeconds` filter with `Heartbeat` (address 18), then inspect the live events.

---

# Unified releases

One versioning and release flow across devices. The `Version` register lets the host identify the protocol, firmware, and hardware actually connected.

**Show:** a real release from schema change to generated interface, firmware image, and installed device version.

_Insert actual release diagram and version example._

---

<!-- _class: demo -->

<!-- _class: code demo -->

# Toolkit + Regulator

```bash
dotnet harp.toolkit list
dotnet harp.toolkit --port COM4
dotnet harp.toolkit verify --port COM4 --report report.html
```

Open the report and explain one check. Then configure the device in Regulator and show the firmware update path.

_Use a freshly powered demo device: verification writes to registers._

---

<!-- _class: code -->

# Firmware update from the CLI

```bash
dotnet harp.toolkit update --port COM4 \
  Behavior-fw3.3-harp1.15-hw2.0-ass0.hex
```

The Toolkit checks firmware compatibility before writing. The filename above is from its documentation; use an image matched to the live demo hardware.

---

# Find it and use it

**Documentation tour:** [Harp start page](https://harp-tech.org/) → [Toolkit generation guide](https://harp-tech.org/toolkit/articles/generate.html) → one generated register reference.

**Python data access:** the current `harp` package handles live devices and recorded datasets. The older `harp-python` package is deprecated.

---

<!-- _class: code -->

# Python: a live device

From the [current Harp Python quickstart](https://github.com/harp-tech/python#quickstart):

```python
from harp import serial
from harp.device import behavior, core

with serial.open_device(behavior, port="COM3") as device:
    print(device.read(core.WhoAmI).payload)
    print(device.read(behavior.AnalogData).payload)
```

---

<!-- _class: code -->

# Python: recorded data

```python
from harp import data

reader = data.open_dataset("session.harp")
analog = reader.read("AnalogData")
print(analog.head())
```

`harp-data` reads logged registers into pandas data frames using the device schema.

---

<!-- _class: divider -->

# What comes next?

Ideas to test with the community.

---

# Future directions

- Harp in the browser: `harp.toolkit-web` live demo
- Extended messages
- A cloud friendly file format
- Possible community topic: ESP32 core and Harp over WiFi

_Separate shipped work from proposals in the spoken narrative._

---

# Join the conversation

What devices, tools, or data workflows would make Harp easier to adopt?

Where should the specification go next?

[Planning discussion](https://github.com/bonsai-rx/conference-planning/discussions/22)

