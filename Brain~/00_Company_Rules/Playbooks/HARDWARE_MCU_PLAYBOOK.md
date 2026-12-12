# Playbook: Hardware & MCU (`Hardware_MCU`)

> Use this playbook for embedded firmware, microcontroller boards (ESP32, STM32, RP2040, Arduino), sensors, and PCB/wiring integration.

## Pre-Build Contract (`01_Project/Departments/Hardware_MCU.md`)
Lock these before Tier 3 workers write firmware:
1. **Target MCU & Toolchain:** Exact chip/board, clock, framework (ESP-IDF, Arduino, STM32Cube, Zephyr, PlatformIO), and flash/RAM budget.
2. **Pinout & Bus Matrix:** GPIO pin numbers, protocol (`UART`, `I2C`, `SPI`, `PWM`, `ADC`), pull-up/down resistors, and **logic voltage levels (`3.3V` vs `5V`)**.
3. **Power & Safety Limits:** Supply voltage/current budget, watchdog timer, brownout handling, and fail-safe pin states on boot/error.

## Verification Gate (Tier 2.5 Review Agent)
1. Zero compiler warnings on pin/ISR/memory-critical paths.
2. Pin definitions in code match `Hardware_MCU.md` 1:1 (zero conflicting GPIO assignments).
3. Non-blocking timing / ISR safety verified; watchdog & fault recovery paths implemented.
4. Serial log / Hardware-in-the-Loop (HIL) smoke test steps documented in `MORNING_REPORT.md`.
