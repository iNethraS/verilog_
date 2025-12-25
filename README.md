# Verilog Digital Design Modules

A comprehensive collection of Verilog HDL implementations for various digital design components. This repository contains modules ranging from basic building blocks like flip-flops and gates to more complex systems like ALUs, FIFOs, and counters. Each module includes a testbench for functional verification.

## Features

### Arithmetic and Logic Units
- **alu**: Arithmetic Logic Unit with basic operations (AND, OR, ADD, SUB)
- **alu2**: Enhanced ALU with additional operations
- **cla**: Carry Look-Ahead Adder for fast addition
- **parallel_adder**: Parallel adder implementation

### Memory and Storage Elements
- **dff**: D Flip-Flop
- **jkff**: JK Flip-Flop
- **tff**: T Flip-Flop

### Counters and Registers
- **sync_bcd_c**: Synchronous BCD Counter
- **sync_bin_c**: Synchronous Binary Counter

### Code Converters
- **bin_to_gray**: Binary to Gray Code Converter
- **gray_to_bin**: Gray to Binary Code Converter

### Encoders and Decoders
- **encoder**: Basic Encoder
- **encoderp**: Priority Encoder
- **decoder**: Decoder

### Data Processing
- **dbi**: Data Bus Inversion for power reduction
- **even_parity**: Even Parity Generator
- **lfsr**: Linear Feedback Shift Register for pseudo-random number generation

### Advanced Components
- **async_FIFO**: Asynchronous FIFO (First-In-First-Out) buffer
- **gfcm**: Generic FIFO Controller Module
- **gfcm2**: Enhanced FIFO Controller
- **transgate**: Transmission Gate implementation

## Requirements

- **ModelSim** or **QuestaSim** simulator (for running simulations)
- Windows environment (due to batch scripts)

## Installation and Setup

1. Clone or download this repository
2. Ensure ModelSim/QuestaSim is installed and available in your PATH
3. Open a command prompt in the project root directory

## Usage

Each module can be simulated independently using the provided batch script:

```bash
sim.bat <module_name>
```

### Examples

```bash
# Simulate the ALU module
sim.bat alu

# Simulate the asynchronous FIFO
sim.bat async_FIFO

# Simulate the D Flip-Flop
sim.bat dff
```

The script will:
1. Navigate to the specified module directory
2. Clean any previous compilations
3. Compile all Verilog files in the directory
4. Run the testbench simulation
5. Display the results

## Project Structure

```
verilog/
├── sim.bat                 # Simulation script
├── .gitignore             # Git ignore rules
├── README.md              # This file
├── alu/                   # ALU module
│   ├── alu.v
│   ├── alu_tb.v
│   └── work/              # Compiled libraries
├── alu2/                  # Enhanced ALU
├── async_FIFO/            # Asynchronous FIFO
├── bin_to_gray/           # Binary to Gray converter
├── ...                    # Other modules
└── work/                  # Root work directory
```

Each module directory contains:
- `*.v`: Verilog source files
- `*_tb.v`: Testbench files
- `work/`: ModelSim compiled libraries (auto-generated)
- `transcript`: Simulation log files (auto-generated)

## Testing

All modules include comprehensive testbenches that verify functionality through simulation. The testbenches typically:
- Instantiate the design under test
- Apply various input stimuli
- Check outputs against expected results
- Report pass/fail status

## Contributing

1. Fork the repository
2. Create a new branch for your feature
3. Add your Verilog module with testbench
4. Ensure the module follows the existing naming conventions
5. Test your implementation using `sim.bat`
6. Submit a pull request

## License

This project is open-source and available under the MIT License.

## Notes

- `.v.bak` files are automatically ignored by Git as they are backup files
- `work/` directories contain compiled simulation libraries and should not be committed
- Some modules may have additional documentation in their respective directories</content>
<parameter name="filePath">d:\Projects\verilog\README.md