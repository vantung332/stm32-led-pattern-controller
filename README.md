# STM32 LED Pattern Controller

Bare-metal ARM assembly project for STM32F1xx that drives 8 LEDs through three animated lighting patterns.

## Patterns

- **Butterfly** — LEDs illuminate symmetrically from outer edges (PA0 & PA7) inward until all are lit.
- **Fade** — LEDs progressively fill from PA0 upward.
- **Water Drop** — A single LED shifts from PA0 to PA7 in a running-light effect.

All three patterns loop continuously in sequence.

## Hardware Requirements

- STM32F103 (or compatible STM32F1xx) development board
- 8 LEDs connected to **PA0–PA7** (active-low configuration)
- 8 current-limiting resistors (220–330 Ω)

## Wiring

| GPIO Pin | Component |
|----------|-----------|
| PA0–PA7  | LEDs (active-low, accent through resistors to VCC) |

## Build

### Keil MDK

1. Create a new project targeting your STM32F1xx device.
2. Add `src/main.s` as the source file.
3. Build and flash.

### GNU ARM Toolchain

```bash
arm-none-eabi-as -mcpu=cortex-m3 -mthumb src/main.s -o main.o
arm-none-eabi-ld main.o -o main.elf -T linker.ld
```

> **Note:** A linker script (`linker.ld`) specific to your board is required when using the GNU toolchain.

## Project Structure

```
stm32-led-pattern-controller/
├── src/
│   └── main.s          # ARM Thumb assembly source
├── .gitignore
└── README.md
```

## License

MIT
