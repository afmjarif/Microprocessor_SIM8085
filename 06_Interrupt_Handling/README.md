# 06 — Interrupt Handling

Programs demonstrating 8085 maskable interrupts (RST 5.5, 6.5, 7.5),
SIM/RIM, and ISR design.

| File | Problem |
|------|---------|
| `problem17_interrupt_rst55_rst65.asm` | RST 5.5 & 6.5 with ISRs that compute & store |
| `problem18_sim_rim_demo.asm` | SIM/RIM mask demo |
| `problem19_rst75_demo.asm` | RST 7.5 (highest maskable priority) demo |

## Interrupt Vector Table

| Interrupt | Vector Address |
|-----------|----------------|
| RST 5.5   | `002CH`        |
| RST 6.5   | `0034H`        |
| RST 7.5   | `003CH`        |

## SIM Byte Layout
Bit: 7 6 5 4 3 2 1 0
SOD SDE X RST5.5 M5.5 M6.5 M7.5 X
(clear) (unmask if 1)
