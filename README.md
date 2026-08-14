# Elevator Controller (Verilog HDL)

A multi-floor **Elevator Controller** implemented in Verilog HDL using Finite State Machine (FSM) architecture for digital VLSI design.

## 📌 Project Overview
This module simulates elevator movement between floors in response to user requests. It controls motor direction (`motor_up`, `motor_down`), monitors current floor position (`current_floor`), and manages door operation (`door_open`).

## 🗂 Project Structure
```
Elevator-Controller-Verilog/
├── src/
│   └── Elevator_Controller.v     # Top-level Verilog RTL module
└── sim/
    └── Elevator_Controller_tb.v  # Testbench module for simulation
```

## ⚙️ Finite State Machine (FSM) States
- `IDLE` (`2'b00`): Evaluates target floor request relative to current floor position.
- `MOVE_UP` (`2'b01`): Increments current floor position and activates upward motor movement.
- `MOVE_DOWN` (`2'b10`): Decrements current floor position and activates downward motor movement.
- `OPEN_DOOR` (`2'b11`): Opens elevator door upon arrival at requested floor, then returns to `IDLE`.

## 🔌 Interface Specifications
| Signal | Type | Description |
|--------|------|-------------|
| `clk` | Input | Clock signal |
| `reset` | Input | Active-high asynchronous reset |
| `request_floor [2:0]` | Input | Requested target floor |
| `current_floor [2:0]` | Output | Current floor position |
| `motor_up` | Output | Motor moving up indicator |
| `motor_down` | Output | Motor moving down indicator |
| `door_open` | Output | Door status indicator |

## 🧪 Simulation & Verification
The testbench (`sim/Elevator_Controller_tb.v`) tests floor navigation sequences across multiple request scenarios.

### Running with Icarus Verilog & GTKWave
```bash
iverilog -o elevator_tb src/Elevator_Controller.v sim/Elevator_Controller_tb.v
vvp elevator_tb
```

## 👤 Author
- GitHub: [@karansanghani3](https://github.com/karansanghani3)
