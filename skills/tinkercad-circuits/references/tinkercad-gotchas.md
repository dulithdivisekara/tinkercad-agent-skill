# Tinkercad Circuits Gotchas & Empirical Notes

## 1. `#include <Arduino.h>` Compile Error
- **Symptom:** `error: 'uint8_t' was not declared in this scope` in Tinkercad even though the code compiles locally.
- **Cause:** Tinkercad's sketch preprocessor extracts function prototypes and inserts them at line 1 **above** `#include <Arduino.h>`.
- **Fix:** Omit `#include <Arduino.h>` from the `.ino` file. Both `arduino-cli` and Tinkercad include `Arduino.h` automatically.

## 2. Tinkercad LDR + 10 kΩ Divider Range
- With the LDR connected to `+5V` and a `10 kΩ` pull-down resistor to `GND`:
  - **Full Dark (slider left):** `~54 ADC` (`~5%`)
  - **Full Bright (slider right):** `~974 ADC` (`~95%`)
- A midpoint threshold of `500 ADC` (`~49%`) sits cleanly in the center of the `54–974` span.

## 3. TMP36 Quantization & Slider Increments
- Arduino Uno's 10-bit ADC (`5.0 V / 1023`) has a step size of `~4.89 mV`, which equals **`~0.49 °C` per ADC count** on a TMP36 (`10 mV/°C`).
- Tinkercad's temperature slider also snaps to discrete steps, so setting `30 °C` may read `31.1 °C` and setting `42 °C` may read `41.9 °C` in the Serial Monitor. Document this honestly as ADC/slider quantization in test reports.

## 4. Public Sharing & reCAPTCHA
- Tinkercad's **Send To -> Invite people** endpoint may return `404` for newly created designs; instead, open the design details page (`https://www.tinkercad.com/things/<ID>`), click **Properties**, switch Privacy to **Public**, and let the human user solve the reCAPTCHA and click **Save changes**.
