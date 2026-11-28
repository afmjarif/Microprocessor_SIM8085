# 8085 Interrupt Handling — RST 5.5 & RST 6.5 Demo

A simple 8085 assembly program that demonstrates **maskable interrupt handling**
using the **SIM instruction**, **interrupt vector tables**, and **ISRs
(Interrupt Service Routines)** that preserve registers and store computed
results in memory.

---

## 📌 Overview

This program:

1. Disables all interrupts.
2. Configures the 8085 interrupt mask via `SIM`:
   - **Unmasks RST 5.5** ✅
   - **Unmasks RST 6.5** ✅
   - **Keeps RST 7.5 masked** ❌
3. Loads `B = 08H` and runs a **countdown loop**.
4. Enables interrupts (`EI`) so ISRs can fire **while the loop is running**.
5. After the loop finishes (`B == 0`), the CPU executes `HLT`.
6. Two ISRs handle the interrupts:
   - **RST 5.5** → computes `05H + 03H` → stores at **`3100H`**
   - **RST 6.5** → computes `08H - 03H` → stores at **`3101H`**

> ⚠️ **Important Note About the Code Below**
> The final version you provided has **two bugs** (details in the
> [Known Issues](#-known-issues-in-the-provided-code) section):
> 1. The `SIM` value `1CH` unmasks **RST 7.5** as well, which contradicts the requirement.
> 2. Both ISRs store to `3100H`, so `3101H` is never written.
>
> A corrected version is provided further down for reference.

---

## 🧠 8085 Interrupt Background (Quick Refresher)

The 8085 has **five hardware interrupts**:

| Interrupt | Vector Address | Maskable? | Priority |
|-----------|----------------|-----------|----------|
| TRAP      | `0024H`        | ❌ No     | Highest  |
| RST 7.5   | `003CH`        | ✅ Yes    | 2        |
| RST 6.5   | `0034H`        | ✅ Yes    | 3        |
| RST 5.5   | `002CH`        | ✅ Yes    | 4        |
| INTR      | Depends        | ✅ Yes    | Lowest   |

Maskable interrupts are controlled by the **SIM (Set Interrupt Mask)** instruction.
The accumulator bit layout for `SIM` is:
