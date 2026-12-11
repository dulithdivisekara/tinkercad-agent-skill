# Tinkercad Circuits Browser UI & Endpoint Mapping

This reference maps Tinkercad Circuits URLs, authentication gates, editor UI surfaces, and browser-automation actions observed during live agentic circuit builds.

## 1. URL & Route Map

| Route / URL | Purpose | Notes for Agents |
| :--- | :--- | :--- |
| `https://www.tinkercad.com/dashboard` | User workspace & project list | Redirects to `/login` when unauthenticated (`401` on `api-reader-prd.tinkercad.com/users`) |
| `https://www.tinkercad.com/login` | Sign-in gateway | Select **Personal accounts** -> **Sign in with Google** (`accounts.google.com`) or **Email or username** (`accounts.autodesk.com`) |
| `https://www.tinkercad.com/things/new?type=circuits` | Create blank Circuits canvas | Requires active session; returns `404` if unauthenticated |
| `https://www.tinkercad.com/things/<ID>/editel` | Interactive Circuits Editor | Main workspace for placing, wiring, coding, and simulating |
| `https://www.tinkercad.com/things/<ID>` | Design Details & Privacy page | Use **Properties** here to change visibility to **Public** |

## 2. Authentication & Anti-Bot Boundaries

1. **Protected Auth Origins (`accounts.google.com`, `accounts.autodesk.com`):**
   - Browser automation sandboxes block agent actions on protected authentication pages, and sandboxed contexts block direct cookie injection (`context.addCookies`, `document.cookie`).
   - **Agent Pattern:** Navigate to `/login`, click **Personal accounts** -> **Sign in with Google** (or Autodesk SSO), then **pause** and ask the human user to finish sign-in in the visible browser pane. Resume the same tab once `/dashboard` loads.
2. **Public Visibility & reCAPTCHA (`recaptcha.net`):**
   - **Send To -> Invite people** inside the editor can return `HTTP 404` on newly created designs.
   - Instead, open `https://www.tinkercad.com/things/<ID>`, click **Properties**, and set Privacy to **Public**.
   - Submitting **Save changes** without solving the embedded `recaptcha.net` challenge returns `HTTP 403: VerifyRecaptcha: Missing captcha token`. Pause and let the user solve the reCAPTCHA and click **Save changes**.

## 3. Circuits Editor UI Map (`/things/<ID>/editel`)

| UI Element | Location | Agent Action |
| :--- | :--- | :--- |
| **Design Title Pill** | Top-left header | Click to rename the circuit (e.g., `Smart Environmental Monitoring & Automation`) |
| **Zoom to Fit (`[ ]`)** | Top-left canvas toolbar | Click after closing the **Code** panel to center the entire circuit for `circuit_overview.png` |
| **Wire Color / Type** | Top toolbar | Select wire colors (`Red` = `+5V`, `Black` = `GND`, distinct colors per signal) |
| **Components Panel** | Right sidebar | Search exact component names (`Breadboard Small`, `Arduino Uno R3`, `Temperature Sensor [TMP36]`, `Photoresistor`, `Resistor`, `LED`, `Piezo`, `DC Motor`, `NPN Transistor (BJT)`, `Diode`) |
| **Inspector Popover** | Top-center when selected | Set resistor values (`10 kΩ`, `220 Ω`, `100 Ω`, `1 kΩ`) or rename parts |
| **Code** Button | Top-right toolbar | Toggle Code drawer; switch dropdown **Blocks -> Text** and confirm the warning modal |
| **Start / Stop Simulation** | Top-right toolbar | Compiles `.ino` via Tinkercad's `avr-gcc` backend and runs live simulation |
| **Serial Monitor** | Bottom of Code drawer | Expand to inspect `9600` baud telemetry lines during tests |

## 4. Interactive Simulation & Evidence Capture

1. **Adjusting Sensor Sliders:** While simulation is running, click the **TMP36** or **Photoresistor** on the breadboard to reveal its live slider above the component, then drag/step it to the target setpoint.
2. **Timing:** Wait at least `2–3` seconds after moving a slider so the `millis()` loop prints a fresh Serial Monitor line matching the new state.
3. **Visual Verification:** Confirm both canvas indicators (LED glow, DC motor RPM readout, piezo sound-wave rings) and the Serial Monitor text match before capturing the screenshot.
