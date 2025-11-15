# Snake Game - FPGA Implementation

A complete Snake game implementation in Verilog for Xilinx Basys3 FPGA board with VGA output.

## Overview

This is a fully functional Snake game designed to run on a Basys3 FPGA development board. The game displays on a VGA monitor at 640x480 resolution and is controlled using the onboard buttons. The snake's current length is displayed on the 8 LEDs.

## Hardware Requirements

- **FPGA Board**: Xilinx Basys3 (Artix-7)
- **Display**: VGA monitor (640x480 @ 60Hz)
- **Connections**: VGA cable from board to monitor
- **Power**: USB power for the Basys3 board

## Game Features

- **Resolution**: 640x480 pixels @ 60Hz VGA
- **Playable Area**: 620x460 pixels (with 20-pixel borders)
- **Snake Size**: Up to 16 segments (configurable via `SIZE` parameter)
- **Controls**: 4-direction movement + reset
- **Score Display**: Snake length shown on 8 LEDs
- **Colors**:
  - Snake: Green
  - Food: Red
  - Boundaries: Blue
  - Background: Black
  - Death Screen: White

## Controls

| Button | Function |
|--------|----------|
| Up (T18) | Move snake up |
| Down (U17) | Move snake down |
| Left (W19) | Move snake left |
| Right (T17) | Move snake right |
| Reset (U18) | Reset game |

## File Structure

```
SnakeGame_Clean/
├── README.md                    # This file
├── src/                         # Source files
│   ├── SnakeGame.v             # Top-level module
│   ├── snakeBehavior.v         # Snake movement logic
│   ├── collisionBehavior.v     # Collision detection
│   ├── foodBehavior.v          # Food generation
│   ├── pixelBehavior.v         # VGA color mapping
│   ├── dirBehavior.v           # Button input handler
│   ├── controlVGA.v            # VGA timing controller
│   ├── masterClk.v             # Clock divider
│   └── db.v                    # Button debounce
├── constraints/
│   └── Basys3.xdc              # Pin assignments
└── sim/
    └── TestBench.v             # Simulation testbenches
```

## Module Descriptions

### Top-Level Module
- **SnakeGame.v**: Main module that instantiates and connects all sub-modules

### Core Game Logic
- **snakeBehavior.v**: Manages snake position array and movement based on direction input
- **foodBehavior.v**: Generates food at pseudo-random positions, increments snake size
- **collisionBehavior.v**: Detects collisions with food, self, and boundaries
- **dirBehavior.v**: Processes button inputs to determine snake direction

### Display & Timing
- **controlVGA.v**: Generates VGA horizontal/vertical sync signals and pixel coordinates
- **pixelBehavior.v**: Maps game state to RGB color values for each pixel
- **masterClk.v**: Divides 100MHz system clock to VGA clock (~25MHz) and game update clock

### Utilities
- **db.v**: Debounces button inputs to prevent spurious signals

## How to Use

### Option 1: Create New Vivado Project

1. **Open Vivado** and create a new project
2. **Select Basys3 board** (xc7a35tcpg236-1)
3. **Add source files**:
   - Add all `.v` files from `src/` directory as Design Sources
   - Add `TestBench.v` from `sim/` as Simulation Sources
   - Add `Basys3.xdc` from `constraints/` as Constraints
4. **Set SnakeGame as top module**
5. **Run Synthesis** → **Implementation** → **Generate Bitstream**
6. **Program the FPGA** and connect VGA monitor

### Option 2: Add to Existing Project

1. Add all files from `src/` folder to your project sources
2. Add `Basys3.xdc` to constraints
3. Set `SnakeGame` as the top-level module
4. Synthesize and implement

## Simulation

The project includes comprehensive testbenches in `sim/TestBench.v`:

- `db_tb` - Tests button debounce
- `test_foodBehavior` - Tests food generation
- `test_collisionBehavior` - Tests collision detection
- `test_dirBehavior` - Tests direction control
- `test_pixel` - Tests pixel color output
- `test_snake` - Tests complete game integration
- `test_snakeBehavior` - Tests snake movement
- `test_controlVGA` - Tests VGA timing

To run simulations in Vivado:
1. Select desired testbench module
2. Run Behavioral Simulation
3. Observe waveforms and verify functionality

## Game Rules

1. **Objective**: Eat food (red squares) to grow your snake
2. **Movement**: Snake moves continuously in the current direction
3. **Growing**: Each food eaten increases snake length by 1
4. **Game Over**: Colliding with yourself or walls ends the game
5. **Reset**: Press reset button to start a new game

## Technical Specifications

- **Clock Frequency**: 100 MHz (Basys3 system clock)
- **VGA Clock**: ~25 MHz (derived from system clock)
- **Update Rate**: ~2 Hz (snake moves every 0.5 seconds)
- **Grid Size**: 10x10 pixels per game unit
- **Max Snake Length**: 16 segments (configurable)
- **VGA Timing**: 800x525 total (640x480 visible)

## Configuration

You can modify the snake size limit by changing the `SIZE` parameter:

```verilog
`define SIZE 16  // Maximum snake length (in snakeBehavior.v and SnakeGame.v)
```