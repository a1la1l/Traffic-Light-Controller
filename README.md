#Traffic Light Controller
A configurable Verilog traffic light controller (FSM) with programmable Red, Green, and Yellow durations.

Has two Verilog implementations of a 3-state traffic light controller (`Red -> Green -> Yellow`) with a simulation testbench.

## Files
- `controller.v` - Method 1. Uses a 5-bit counter with hardcoded state transitions (`if/else` at 10, 13, and 23 cycles).
- `controller2.v` - Method 2. Uses a 6-bit counter and a `case` statement with configurable 6-bit inputs (`redtime`, `greentime`, `yellowtime`).
- `testbench.v` - Runs a 10ns clock, holds reset for 20ns, and tests `controller2` with `redtime = 10`, `greentime = 10`, `yellowtime = 3` for 500ns. (Includes a commented-out block to swap in `controller`.)
