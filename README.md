<p align="center">
  <a href="https://www.tinkercad.com/circuits" target="_blank" rel="noopener noreferrer">
    <img src="assets/tinkercad-logo.png" width="260" alt="Autodesk Tinkercad Logo" />
  </a>
</p>

<h1 align="center">tinkercad-agent-skill</h1>

<p align="center">
  An agent-ready <code>SKILL.md</code> playbook and browser UI map enabling AI coding agents to design, wire, compile-verify, simulate, and test Arduino Uno circuits in Tinkercad Circuits.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Format-SKILL.md-2563EB?style=flat-square" alt="SKILL.md">
  <img src="https://img.shields.io/badge/Target-Tinkercad%20Circuits-00979D?style=flat-square" alt="Tinkercad Circuits">
  <img src="https://img.shields.io/badge/Verify-arduino--cli-111111?style=flat-square" alt="arduino-cli">
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-16A34A?style=flat-square" alt="MIT License"></a>
</p>

<p align="center">
  <a href="#quick-start--copy-paste-prompt">Quick Start</a> &bull;
  <a href="#overview">Overview</a> &bull;
  <a href="#browser-ui--endpoint-map">UI Map</a> &bull;
  <a href="#sample-output">Sample Output</a> &bull;
  <a href="#showcase-project">Showcase</a> &bull;
  <a href="#repository-structure">Structure</a> &bull;
  <a href="#contributing">Contributing</a> &bull;
  <a href="#license">License</a>
</p>

## Quick Start & Copy-Paste Prompt

### 1. Install the Skill (Terminal)
```bash
git clone https://github.com/dulithdivisekara/tinkercad-agent-skill.git && cd tinkercad-agent-skill && chmod +x install.sh && ./install.sh
```

For Claude Code or project-local `.agents` directories:
```bash
./install.sh --target ~/.claude/skills --copy
./install.sh --target /path/to/your-project/.agents/skills
```

### 2. Copy & Paste This Prompt into Your AI Agent
```text
Using the tinkercad-circuits skill, design and build an Arduino Uno circuit in Tinkercad Circuits (https://www.tinkercad.com/circuits) for [DESCRIBE YOUR CIRCUIT]. First compile-verify the .ino sketch locally with arduino-cli (omitting #include <Arduino.h>), then open Tinkercad in the browser, place components using the non-overlapping 3-zone breadboard layout with color-coded orthogonal wires, run systematic simulation tests with the Serial Monitor open, and capture clean screenshots of both the circuit overview and each test case.
```

## Overview

`tinkercad-agent-skill` teaches AI coding agents (Antigravity, Claude Code, Codex CLI, Cursor, and Gemini CLI) how to operate **Tinkercad Circuits** (`https://www.tinkercad.com/circuits`) reliably through browser automation and `arduino-cli`. It encodes the exact layout rules, preprocessor workarounds, UI routes, and verification steps required to go from an idea to a wired, simulated, and screenshot-verified circuit:

- **Compile-First Verification:** Validates `.ino` firmware locally with `arduino-cli --fqbn arduino:avr:uno --warnings all` before touching the browser.
- **Tinkercad Preprocessor Fix:** Prevents the `uint8_t was not declared in this scope` error caused by Tinkercad inserting function prototypes above `#include <Arduino.h>`.
- **Non-Overlapping 3-Zone Layout:** Places bulky actuators above the breadboard, components on spaced columns, and the Arduino Uno below, with orthogonal color-coded wires.
- **Hardware Safety Rules:** Enforces NPN transistor low-side switching (`2N2222`) + `1N4007` flyback diode protection for DC motors and current-limiting resistors for LEDs.
- **Systematic Simulation & Capture:** Drives sensor sliders, reads `9600` baud Serial Monitor telemetry, documents 10-bit ADC quantization, and captures clean evidence screenshots.

## Browser UI & Endpoint Map

The complete route, auth boundary, and editor control reference lives in [browser-ui-mapping.md](skills/tinkercad-circuits/references/browser-ui-mapping.md):

| Surface / Route | Purpose | Agent Behavior |
| :--- | :--- | :--- |
| `/dashboard` & `/things/new?type=circuits` | Workspace & new canvas | Redirects to `/login` if unauthenticated |
| `/login` (`accounts.google.com` / `autodesk.com`) | Authentication | Pause and hand off to user in visible browser pane |
| `/things/<ID>/editel` | Circuits Editor | Search Components, wire 3-zone layout, Code (`Blocks -> Text`), Start Simulation, Serial Monitor |
| `/things/<ID>` -> `Properties` | Privacy (`Public`) | User solves `recaptcha.net` challenge before **Save changes** |

## Sample Output

Below is a real circuit designed, wired, simulated, and captured end-to-end by an AI agent using this skill:

| System Architecture | Non-Overlapping Breadboard Layout | Live Simulation & Serial Monitor |
| :---: | :---: | :---: |
| <img src="assets/system_architecture.png" width="260" alt="Architecture"> | <img src="assets/circuit_overview.png" width="260" alt="Circuit Overview"> | <img src="assets/simulation_sample.png" width="260" alt="Live Simulation"> |

## Showcase Project

An entire end-to-end Arduino Uno project, including verified firmware, pinout documentation, 3-zone Tinkercad wiring, and 6 live simulation test screenshots, was built using this skill:

- **Sample Repository:** [dulithdivisekara/smart-env-monitor-arduino](https://github.com/dulithdivisekara/smart-env-monitor-arduino)

## Repository Structure

```text
.
├── assets/                                     # Tinkercad logo and sample circuit PNGs
├── CODE_OF_CONDUCT.md                          # Community behavior standards
├── CONTRIBUTING.md                             # Skill contribution guidelines
├── install.sh                                  # Cross-agent skill installer (symlink or copy)
├── LICENSE                                     # MIT License
├── README.md                                   # Documentation and copy-paste prompt
├── SECURITY.md                                 # Auth, CAPTCHA, and hardware safety policy
└── skills/
    └── tinkercad-circuits/
        ├── SKILL.md                            # Core agent instructions and 5-stage workflow
        └── references/
            ├── browser-ui-mapping.md           # Tinkercad URLs, auth gates, and editor UI map
            ├── tinkercad-gotchas.md            # Preprocessor, ADC range, and quantization notes
            └── wiring-and-layout.md            # 3-zone breadboard layout and wire color standard
```

## Contributing

Contributions are welcome. Read [CONTRIBUTING.md](CONTRIBUTING.md) and [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) before opening a pull request, and review [SECURITY.md](SECURITY.md) for browser-automation and electrical safety boundaries.

## License

Released under the [MIT License](LICENSE). Maintained by **Dulith Divisekara** (`contact@dulith.me`).
