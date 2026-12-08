# 🚦 4-Way Traffic Light Controller Using VHDL

A 4-Way Traffic Light Controller designed using VHDL and Finite State Machine (FSM), simulated in Xilinx Vivado 2025.2.

## 📌 Project Overview
This project implements a traffic signal control system for a four-way road intersection. It manages traffic signals for North, South, East and West directions using predefined FSM states to control vehicle movement.

## 🛠️ Technologies Used
- VHDL (Hardware Description Language)
- Xilinx Vivado 2025.2
- Finite State Machine (FSM)
- Vivado Simulator

## ⚙️ Features
- Four-way traffic signal control.
- FSM-based sequential operation.
- Clock-driven state transitions.
- RED, YELLOW and GREEN signal control.
- Functional simulation using a VHDL testbench.

## 📂 Repository Structure

```text
4-Way-Traffic-Light-Controller/
│
├── traffic_light_fsm.vhd
├── tb_traffic_light_fsm.vhd
├── Screenshot 2026-10-03 221537.png
└── README.md
```

## 📄 File Description
| File Name | Description |
|---|---|
| `traffic_light_fsm.vhd` | Main traffic light controller design |
| `tb_traffic_light_fsm.vhd` | VHDL testbench for simulation |
| `Screenshot 2026-10-03 221537.png` | Vivado simulation result |

## 🔄 Working Principle
- The controller operates using a Finite State Machine.
- Each state represents a particular traffic signal condition.
- Signals change according to predefined state transitions.
- Yellow signals provide transition between green and red phases.
- The sequence repeats continuously.

## 📊 Simulation Result

The design was simulated using Xilinx Vivado 2025.2. The simulation screenshot is included below.

![Traffic Light Simulation](Screenshot 202026-10-03%20221537.png)

## 🚀 Future Improvements
- Vehicle density-based traffic control.
- Emergency vehicle priority.
- Pedestrian crossing functionality.
- FPGA hardware implementation.

## 👨‍💻 Author
**Harshit Gangwar**

B.Tech – Electronics and Communication Engineering
