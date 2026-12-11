---
name: tinkercad-circuits
description: >-
  End-to-end workflow for AI agents to design, wire, compile-verify, simulate,
  and capture test evidence for Arduino Uno circuits in Tinkercad Circuits
  (www.tinkercad.com/circuits) using arduino-cli and browser automation. Covers
  non-overlapping breadboard placement, color-coded orthogonal wiring, safe
  motor/actuator drivers, browser UI/endpoint mapping, Tinkercad preprocessor
  quirks, and systematic test capture.
license: MIT
metadata:
  version: 1.1.0
  compatibility: Antigravity, Claude Code, Codex CLI, Cursor, Gemini CLI
  triggers:
    - tinkercad circuit
    - arduino simulation
    - breadboard wiring
    - virtual arduino testing
---

# Tinkercad Circuits Engineering Skill

Build, verify, and document reproducible Arduino Uno circuits in **Tinkercad Circuits** (`https://www.tinkercad.com/circuits`) without overlapping components, wiring errors, or compilation surprises.

## Required Tools & Capabilities

| Tool | Purpose | Required? |
| :--- | :--- | :--- |
| **`arduino-cli`** (`arduino:avr` core) | Local compile verification (`--fqbn arduino:avr:uno --warnings all`) before pasting into Tinkercad | Recommended |
| **Browser Automation** (`browser` subagent / Playwright / Chrome DevTools) | Placing components, wiring, pasting Text code, running simulation, adjusting sensor sliders, capturing screenshots | Required |
| **Python (`python-docx` / `matplotlib`)** | Optional report generation and system architecture diagrams | Optional |

## End-to-End Workflow

### 1. Design & Compile-Verify Firmware Locally
1. Define the pin map and electrical protection first (see [references/wiring-and-layout.md](references/wiring-and-layout.md)).
2. Write the `.ino` sketch using **non-blocking `millis()`** for periodic Serial Monitor output (`9600` baud) so actuator control loops remain responsive.
3. **Critical Tinkercad Preprocessor Rule:** Do **not** include `#include <Arduino.h>` in sketches intended for Tinkercad. Tinkercad's preprocessor inserts function prototypes at line 1 above `#include <Arduino.h>`, causing `uint8_t was not declared in this scope` errors. Omitting it compiles cleanly in both `arduino-cli` and Tinkercad.
4. Compile locally first:
   ```bash
   arduino-cli compile --fqbn arduino:avr:uno --warnings all path/to/sketch
   ```

### 2. Authenticate & Open Tinkercad Circuits
1. Navigate to `https://www.tinkercad.com/dashboard` or `https://www.tinkercad.com/things/new?type=circuits` (see [references/browser-ui-mapping.md](references/browser-ui-mapping.md) for all URLs and UI controls).
2. **Auth & CAPTCHA Boundary:** If Tinkercad redirects to `/login`, `accounts.google.com`, `accounts.autodesk.com`, or presents a `recaptcha.net` challenge (such as when changing Design Properties to **Public**), pause and ask the user to complete sign-in or the CAPTCHA directly in the visible browser pane, then resume the same session.

### 3. Non-Overlapping Breadboard Layout & Wiring
Follow the **3-Zone Vertical Stack** (details in [references/wiring-and-layout.md](references/wiring-and-layout.md)):
1. **Top Zone:** Bulky off-board actuators (Piezo Buzzer on top-left, DC Motor/Fan on top-right).
2. **Middle Zone:** **Breadboard Small** centered, with every sensor, LED, resistor, transistor, and diode placed on **distinct, well-spaced columns** (minimum 2–3 empty columns between components).
3. **Bottom Zone:** **Arduino Uno R3** centered below the breadboard.
4. **Power Rails:** Bridge Arduino `5V` -> bottom `+` rail (Red) and `GND` -> bottom `-` rail (Black), and jump bottom rails to top rails on the left edge.
5. **Orthogonal Color-Coded Wires:** Route wires horizontally/vertically around component bodies—never across ICs, sensors, or breadboard pins.
6. **Hardware Safety:** Never drive a DC motor or relay directly from an Arduino pin. Always use an NPN BJT (`2N2222`) low-side switch + `1 kΩ` base resistor + reverse-biased `1N4007` flyback diode across the motor terminals.

### 4. Paste Code, Calibrate Sensors & Capture Clean Overview
1. Stop simulation if running, close the **Code** panel, click **Zoom to fit**, and capture `circuit_overview.png` showing the full non-overlapping layout.
2. Open **Code** -> switch **Blocks** dropdown to **Text** -> paste the verified `.ino` sketch.
3. Click **Start Simulation** and open **Serial Monitor**.
4. **Empirical Calibration:** Sweep analog sensors (e.g., LDR slider from Dark to Bright) and record Tinkercad's actual min/max ADC values before finalizing thresholds (see [references/tinkercad-gotchas.md](references/tinkercad-gotchas.md)).

### 5. Systematic Testing & Evidence Capture
1. Test **normal operation**, **exact threshold boundaries**, and **simultaneous environmental changes** (minimum 5–6 scenarios).
2. For each test case, adjust the sensor sliders, wait >= 2 seconds for a fresh Serial Monitor line, and capture a screenshot showing **both** the active canvas indicators (LED glow, motor RPM, piezo sound waves) and the Serial Monitor output.
3. Record slider setpoints, measured Serial Monitor values (noting 10-bit ADC quantization of `~0.49 °C/step`), expected vs. actual actuator states, and Pass/Fail status.
4. To share, open `https://www.tinkercad.com/things/<ID>` -> **Properties** -> set Privacy to **Public** (user solves reCAPTCHA if prompted) and verify the public URL.
