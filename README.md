
---

# Logic Function Selector (Simple 2-Bit ALU)

## Project Overview

This project implements a basic combinational logic selector on the **Digilent Basys 3 FPGA**. It acts as a 1-bit ALU slice that performs four different logical operations (AND, OR, XOR, NAND) based on the state of physical switches.

## Hardware Requirements

* **Board:** Basys 3 (Artix-7 XC7A35T)
* **Inputs:** 2 Data Switches, 2 Selection Switches
* **Output:** 1 LED

---

## 1. Functional Specification

The circuit selects one of four logic operations based on a 2-bit selector ().

|  | Operation | Logic Result () |
| --- | --- | --- |
| `00` | **AND** |  |
| `01` | **OR** |  |
| `10` | **XOR** |  |
| `11` | **NAND** |  |

---

## 2. Simulation (Verification)
<img width="1068" height="721" alt="simulation" src="https://github.com/user-attachments/assets/ba7badb2-f172-4329-9763-7146ce21a888" />

Before deploying to hardware, the design is verified using a VHDL testbench.

### Steps to run simulation:

1. Open **Vivado** and load the project.
2. In the **Sources** pane, right-click on `tb_logic_selector.vhd` and select **Set as Top**.
3. Click **Run Simulation > Run Behavioral Simulation**.
4. Observe the waveform to ensure the output `Y` matches the truth table logic for all combinations of `A`, `B`, and `Sel`.

> **Note:** Check for transitions where `Sel` changes. The output `Y` should update instantly (combinational delay only) without waiting for a clock pulse.

---

## 3. Implementation (Hardware)
<img width="1216" height="623" alt="schematics" src="https://github.com/user-attachments/assets/a8b30ab3-3ac5-473e-b818-ace453b086c1" />

To run this on your Basys 3, we map the VHDL ports to the physical pins of the FPGA.

### Pin Mapping (XDC Constraints)

The following mapping is used in the `Basys3_Master.xdc` file:

* **:** Switch `SW0` (Pin V17)
* **:** Switch `SW1` (Pin V16)
* **:** Switch `SW14` (Pin T1)
* **:** Switch `SW15` (Pin R2)
* **:** LED `LD0` (Pin L1)
* **:** LED `LD1` (Pin P1)
* **:** LED `LD2` (Pin N3)
* **:** LED `LD3` (Pin P3)
* **:** LED `LD4` (Pin U3)
Each LED shows the state of the switch and the last one shows the result of the component LD(4)

### Steps to Implement:

1. **Synthesize:** Click **Run Synthesis** to check for syntax errors and logic optimization.
2. **Implement:** Click **Run Implementation** to route the design on the Artix-7 chip.
3. **Generate Bitstream:** Click **Generate Bitstream** to create the `.bit` file.
4. **Program Board:** Connect your Basys 3 via USB, open **Hardware Manager**, and "Program Device".

---

## Project Structure

* `/src`: Contains the design source code (`logic_selector.vhd`).
* `/sim`: Contains the testbench for simulation (`tb_logic_selector.vhd`).
* `/constraints`: Contains the `.xdc` file for the Basys 3 board.

---

link to the video demo : https://youtube.com/shorts/GPeJ7-EZ8wI?si=AEq6Fg9GM38RQ9Hs
