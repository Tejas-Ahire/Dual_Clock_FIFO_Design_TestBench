# Asynchronous FIFO Verilog Project

## Overview
This project implements an Asynchronous FIFO (First-In-First-Out) buffer with independent read and write clock domains. The design includes comprehensive testbench for verification with multiple test scenarios.

## Project Files
- `asyFifoProj.v` - Asynchronous FIFO RTL design
- `asyFifoProj_tb.v` - Testbench with multiple test scenarios

## Design Specifications

### Parameters
| Parameter | Default Value | Description |
|-----------|---------------|-------------|
| DEPTH | 16 | Number of entries in FIFO |
| DATA_WIDTH | 12 | Width of data bus in bits |
| PTR_WIDTH | $clog2(DEPTH) | Width of read/write pointers |

### Clock Domains
- **Write Clock**: 8ns period (62.5 MHz)
- **Read Clock**: 10ns period (100 MHz)
- **Clock Domain Crossing**: Handled using pointer and toggle bit synchronization

### Interface Signals

#### Input Signals
| Signal | Width | Description |
|--------|-------|-------------|
| wr_clk | 1 | Write clock |
| rd_clk | 1 | Read clock |
| rst | 1 | Active high reset |
| wrEn_i | 1 | Write enable |
| rdEn_i | 1 | Read enable |
| wdata_i | DATA_WIDTH | Write data |

#### Output Signals
| Signal | Width | Description |
|--------|-------|-------------|
| rdata_o | DATA_WIDTH | Read data |
| full_o | 1 | FIFO full flag |
| empty_o | 1 | FIFO empty flag |
| overflw_o | 1 | Overflow flag (write when full) |
| underflw_o | 1 | Underflow flag (read when empty) |

## Features
- **Asynchronous Operation**: Independent read and write clock domains
- **Gray Code Conversion**: For safe clock domain crossing (toggle-based implementation)
- **Full/Empty Detection**: Accurate status flags
- **Overflow/Underflow Protection**: Error flags for invalid operations
- **Parameterized Design**: Configurable depth and data width

## Test Scenarios

The testbench includes the following test cases:

1. **5r_5w_test** (Default)
   - Write 5 entries
   - Read 5 entries
   - Verifies basic read/write functionality

2. **1r_1w_test**
   - Write 1 entry
   - Read 1 entry
   - Verifies single transaction

3. **r_w_test**
   - Write DEPTH entries (16)
   - Read DEPTH entries (16)
   - Verifies full FIFO operation

4. **empty_test**
   - No writes
   - Attempt to read DEPTH entries
   - Verifies underflow detection

5. **full_test**
   - Write DEPTH+10 entries (26)
   - Read DEPTH entries
   - Verifies overflow detection

6. **1wr_test**
   - Write 1 entry only
   - Tests write operation in isolation

7. **1rd_test**
   - Read 1 entry only
   - Tests read operation in isolation

## Running the Simulation

### Using ModelSim
```bash
vlog asyFifoProj.v asyFifoProj_tb.v
vsim -c top -do "run -all"
```


### Viewing Waveforms
Add the following to testbench initial block for VCD dump:
```verilog
initial begin
    $dumpfile("fifo_waveform.vcd");
    $dumpvars(0, top);
end
```

## Changing Test Cases

To run a different test scenario, modify the `testcase` variable in the testbench:
```verilog
testcase = "5r_5w_test";  // Change this to desired test case name
```

Available test cases:
- `"5r_5w_test"`
- `"1r_1w_test"`
- `"r_w_test"`
- `"empty_test"`
- `"full_test"`
- `"1wr_test"`
- `"1rd_test"`

## Author
Tejas Ahire
