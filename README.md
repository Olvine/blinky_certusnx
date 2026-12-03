# LED Blinker on the Certus-NX Versa

The first project of the Lattice Radiant tutorial: an LED that blinks once a second, with a push-button reset.

| Path | Contents |
|---|---|
| `rtl/blink.sv` | Blinker core: toggles its output every `HALF_PERIOD` clock cycles, synchronous reset |
| `rtl/blink_certusnx.sv` | Board top: 25 MHz clock, reset synchronizer for button SW2, LED 0 (lit when low) |
| `constraints/blink.pdc` | 25 MHz clock constraint, pins F16 (clock), J16 (SW2), B3 (LED 0), I/O types |
| `sim/blink_tb.sv` | Self-checking testbench (uses a short `HALF_PERIOD` so it runs in nanoseconds) |
| `scripts/create_project.tcl` | Recreates the Radiant project under `build/` |
| `scripts/build.tcl` | Recreates the project and builds the bitstream |
| `sim/run_sim.do` | Runs the testbench in Questa |

**Tool:** Lattice Radiant 2026.1  ·  **Device:** LFD2NX-40-8BG256C  ·  **Board:** Certus-NX Versa (FPGA-EB-02032)

## Build

```bash
radiantc scripts/build.tcl            # project + synthesis, map, place and route, bitstream
radiantc scripts/create_project.tcl   # or only the project, then open build/blink_certusnx/blink_certusnx.rdf
```

`radiantc` is in `<Radiant install>/bin/lin64` (Linux) or `bin\nt64` (Windows). The bitstream is written to
`build/blink_certusnx/impl_1/blink_certusnx_impl_1.bit`, and the script prints the timing summary.

## Simulate

```bash
cd sim
vsim -c -do run_sim.do                # expected: FACTORY_PASS checks=18
```

Use the QuestaSim bundled with Radiant (`<Radiant install>/questasim/bin`).

## On the board

After programming, LED 0 blinks once a second. Press and hold SW2 to hold it in reset.

## Status

Built and checked in software: the bitstream builds with 0 timing errors, and the testbench passes.
The tutorial was recorded without a board, so this project has not been tested on hardware yet.
