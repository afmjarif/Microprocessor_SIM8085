# Microprocessor, Microcontroller & Embedded Systems — Lab Repository

>- **Course:** Microprocessor, Microcontroller & Embedded Systems
>- **Instructor:** Iqbal Mahmood Sajid
>- **Department:** Computer Science & Engineering (CSE)
>- **University:** Manarat International University (MIU)

This repository contains my solutions to the lab problems, assignments, and
practice exercises for the **Microprocessor, Microcontroller & Embedded
Systems** course. All programs are written in **8085 Assembly Language** and
tested on the **SIM8085** simulator.

---

## 📌 About This Repository

Throughout the semester, we solve a variety of low-level programming problems
covering the **Intel 8085 microprocessor** — instruction sets, arithmetic and
logical operations, loops, subroutines, interrupt handling, memory
manipulation, and more.

Every problem is:
1. **Understood** — requirements are broken down carefully.
2. **Solved** — written in clean, commented 8085 assembly.
3. **Tested** — verified on the **SIM8085** simulator.
4. **Documented** — stored here with an explanation and expected output.

This repository serves as:
- 📚 A **study reference** for the course.
- 🧪 A **record of lab work**.
- 🔁 A **revision aid** before exams.

---

## 🛠️ Tools & Environment

| Tool | Purpose |
|------|---------|
| **SIM8085** | 8085 microprocessor simulator (assemble, run, debug) |
| **8085 Assembly Language** | Programming language used |
| **Intel 8085 Datasheet** | Reference for instruction set & timing |

> 💡 SIM8085 is a free, browser-based 8085 simulator. Programs can be assembled,
> executed step-by-step, and memory/registers can be inspected in real time.

---

## 📁 Repository Structure

```
Microprocessor_SIM8085/
│
├── README.md
├── LICENSE
├── .gitignore
├── 01_Basic_Arithmetic/            ← Addition, subtraction, multiplication, division
├── 02_Logical_Operations/          ← AND, OR, XOR, NOT, shifts, rotates
├── 03_Loop_Programs/               ← Counters, sum of series, factorial
├── 04_Array_Memory_Operations/     ← Largest/smallest, sorting, searching
├── 05_Subroutines/                 ← CALL/RET, stack operations
├── 06_Interrupt_Handling/          ← RST 5.5, 6.5, 7.5, SIM/RIM, ISRs
├── 07_Code_Conversion/             ← BCD, HEX, ASCII conversions
└── 08_Miscellaneous/               ← Delay loops, bit manipulation, etc.
```
---

## 📖 Problem Index

| # | Problem | Concept | Folder |
|---|---------|---------|--------|
| 01 | Add two 8-bit numbers | Arithmetic | `01_Basic_Arithmetic` |
| 02 | Subtract two 8-bit numbers | Arithmetic | `01_Basic_Arithmetic` |
| 03 | Multiply two 8-bit numbers | Arithmetic | `01_Basic_Arithmetic` |
| 04 | Divide two 8-bit numbers | Arithmetic | `01_Basic_Arithmetic` |
| 05 | AND, OR, XOR operations | Logical | `02_Logical_Operations` |
| 06 | Rotate accumulator | Logical | `02_Logical_Operations` |
| 07 | Shift accumulator | Logical | `02_Logical_Operations` |
| 08 | Sum of a series (1..N) | Loop | `03_Loop_Programs` |
| 09 | Factorial of a number | Loop | `03_Loop_Programs` |
| 10 | Fibonacci series | Loop | `03_Loop_Programs` |
| 11 | Largest in array | Array | `04_Array_Memory_Operations` |
| 12 | Smallest in array | Array | `04_Array_Memory_Operations` |
| 13 | Sort array ascending | Array | `04_Array_Memory_Operations` |
| 14 | Search element | Array | `04_Array_Memory_Operations` |
| 15 | Add using subroutine | Subroutine | `05_Subroutines` |
| 16 | Stack demo (PUSH/POP) | Subroutine | `05_Subroutines` |
| 17 | RST 5.5 & RST 6.5 interrupts | Interrupt | `06_Interrupt_Handling` |
| 18 | SIM/RIM demo | Interrupt | `06_Interrupt_Handling` |
| 19 | RST 7.5 demo | Interrupt | `06_Interrupt_Handling` |
| 20 | HEX to BCD | Conversion | `07_Code_Conversion` |
| 21 | BCD to HEX | Conversion | `07_Code_Conversion` |
| 22 | ASCII conversion | Conversion | `07_Code_Conversion` |
| 23 | Delay loop | Timing | `08_Miscellaneous` |
| 24 | Bit manipulation | Misc | `08_Miscellaneous` |

---

## ▶️ How to Run a Program in SIM8085

1. Open [SIM8085](https://www.sim8085.com/) (or your local SIM8085 install).
2. Paste the contents of any `.asm` file into the editor.
3. Click **Assemble**.
4. Set the **Program Counter** to the program's origin (e.g., `2000H`).
5. Click **Run** (or **Step** to trace execution).
6. Open the **Memory** / **Registers** viewer to inspect results.
7. For interrupt programs, use the simulator's **RST 5.5 / 6.5 / 7.5**
   toggle buttons to trigger interrupts during execution.

---

## 🧾 Conventions Used

- Programs start at `ORG 2000H` unless stated otherwise.
- Results are stored at `3000H` or as specified in the problem.
- ISRs always preserve registers with `PUSH PSW` / `PUSH B` before use.
- Every file is fully commented.

---

## 👨‍🎓 Author
```
Name: A F M Atik Bokhtiar Jarif
Student ID: 2465CSE01164
Course: Microprocessor, Microcontroller & Embedded Systems
Instructor: Iqbal Mahmood Sajid
Department: Computer Science And Engineering
Manarat International University (MIU)
```
---

## 🙏 Acknowledgements

Special thanks to **Iqbal Mahmood Sir** for his guidance throughout the
course, and to the open-source **SIM8085** simulator team.

---

## 📜 License

Educational use only. See [LICENSE](./LICENSE).
