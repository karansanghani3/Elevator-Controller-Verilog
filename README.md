# Energy-Efficient Multi-Floor Elevator Controller (Verilog HDL)

An **Energy-Efficient Multi-Floor Elevator Controller** implemented in Verilog HDL using a Finite State Machine (FSM) architecture for digital VLSI design and FPGA implementation.

---

## 📌 Project Overview
This module models an intelligent 8-floor elevator system (Floors 0 to 7) optimized for energy conservation. Unlike traditional basic controllers that process requests sequentially or overshoot target floors, this controller implements a **Nearest-Floor-First + SCAN (LOOK)** scheduling algorithm. It dynamically prioritizes the closest pending calls to minimize motor run-time, handles multiple simultaneous floor requests, and accommodates on-the-fly requests while moving.

---

## 🚀 Key Features & Highlights
- **Energy-Saving Scheduling**: In `IDLE`, the controller computes distance to all active floor calls and navigates to the nearest floor first (e.g., if at Floor 3 with calls at Floor 6 and Floor 2, it services Floor 2 first, saving motor wear and energy).
- **Multi-Floor Request Memory**: Internal 8-bit bitmask register (`req[7:0]`) buffers multiple requests asynchronously.
- **En-Route Request Servicing**: Automatically stops to pick up or drop off passengers at intermediate floors along its current direction without reversing prematurely.
- **Runaway & Boundary Protection**: Eliminates infinite floor-increment bugs with target lookahead and boundary bounds ($0$ to $7$).

---

## 🗂 Project Structure
```
Elevator-Controller-Verilog/
├── src/
│   └── Elevator_Controller.v     # Top-level synthesizable Verilog RTL module
├── sim/
│   └── Elevator_Controller_tb.v  # Generalized simulation testbench
├── .gitignore                    # Git ignore file
└── README.md                     # Project documentation & overview
```

---

## ⚙️ Finite State Machine (FSM) Architecture

| State | Encoding | Description |
|---|---|---|
| `IDLE` | `2'b00` | Monitors pending floor requests in `req[7:0]`, selects nearest target floor, and decides direction. |
| `MOVE_UP` | `2'b01` | Increments `current_floor` floor-by-floor and activates upward motor movement (`motor_up = 1`). |
| `MOVE_DOWN` | `2'b10` | Decrements `current_floor` floor-by-floor and activates downward motor movement (`motor_down = 1`). |
| `OPEN_DOOR` | `2'b11` | Halts motors, opens elevator door (`door_open = 1`), clears the serviced floor request, and returns to `IDLE`. |

---

## 🔌 Interface Specifications

| Signal | Direction | Width | Description |
|---|---|---|---|
| `clk` | Input | 1 bit | System clock signal |
| `reset` | Input | 1 bit | Active-high asynchronous reset |
| `request_floor` | Input | 3 bits | Requested floor number (`0` to `7`) |
| `req_valid` | Input | 1 bit | Pulse / Enable signal when a floor button is pressed |
| `current_floor` | Output | 3 bits | Current floor position of the elevator |
| `motor_up` | Output | 1 bit | Asserted high when elevator motor is moving upward |
| `motor_down` | Output | 1 bit | Asserted high when elevator motor is moving downward |
| `door_open` | Output | 1 bit | Asserted high when elevator door is open |

---

## 🧪 Simulation & Verification
The testbench ([`sim/Elevator_Controller_tb.v`](sim/Elevator_Controller_tb.v)) provides a generalized test suite verifying:
1. **Reset Initialization** (Ground floor initialization).
2. **Single-Floor Navigation** (Moving up and down).
3. **Boundary Floor Tests** (Ground floor `0` and Top floor `7`).
4. **Energy-Saving Multi-Floor Sequence** (Nearest floor prioritization).
5. **On-the-Fly Dynamic Requests** (Servicing requests registered while in transit).

### Running Simulation with Icarus Verilog & GTKWave
```bash
iverilog -o elevator_tb src/Elevator_Controller.v sim/Elevator_Controller_tb.v
vvp elevator_tb
```

---

## 👤 Author
- GitHub: [@karansanghani3](https://github.com/karansanghani3)
