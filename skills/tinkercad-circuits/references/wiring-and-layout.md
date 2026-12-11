# Non-Overlapping Layout & Wiring Standard

## 1. 3-Zone Vertical Stack

Keep components separated into three clean horizontal bands so no bodies, labels, or wires overlap:

```text
[ Top Zone ]      Piezo Buzzer (left)          DC Motor / Fan (right)
                         \                            /
[ Middle Zone ]   ================ Small Breadboard ================
                  (Resistors, LED, TMP36, LDR, Diode, NPN BJT)
                         |        |        |        |
[ Bottom Zone ]   ============== Arduino Uno R3 ====================
```

## 2. Example Column Spacing (Small Breadboard, 30 Columns)

| Columns | Row | Component | Notes |
| :--- | :--- | :--- | :--- |
| `5` | `f`–`d` | `100 Ω` Resistor | Piezo series damping resistor |
| `9–10` | `j` / `f`–`d` | `LED` + `220 Ω` Resistor | Cathode col 9 (`-` rail), Anode col 10 -> `220 Ω` -> `D6` |
| `14–16` | `e` | `TMP36` | `+Vs` (`+` rail), `Vout` (`A0`), `GND` (`-` rail) |
| `19–20` | `j` / `f`–`d` | `LDR` + `10 kΩ` Resistor | LDR col 19 (`+` rail) to col 20 (`A1` + `10 kΩ` to `-` rail) |
| `23` | `f`–`d` | `1N4007` Flyback Diode | Cathode band to `+5V` rail, Anode to BJT Collector |
| `25–27` | `e` | `2N2222` NPN BJT | Collector (`C`), Base (`B`), Emitter (`E` -> `-` rail) |
| `29` | `f`–`d` | `1 kΩ` Base Resistor | `D9` -> `1 kΩ` -> Base (`B`) |

## 3. Standard Wire Color Coding

| Signal | Color |
| :--- | :--- |
| `+5V` Power | Red |
| `GND` Return | Black |
| Analog Input `A0` | Orange |
| Analog Input `A1` | Yellow |
| Digital Output `D6` (LED) | Green |
| Digital Output `D8` (Buzzer) | Purple |
| Digital Output `D9` (Motor Base) | Blue |
| Motor Collector / Flyback Node | Turquoise |
