# 10-bit general-purpose counter in SystemVerilog

RTL I designed individually during the **Infineon Digital Design & Verification Summer School** (Bucharest, July 2026).
The block is a configurable 10-bit counter with a memory-mapped register interface and three functions:

- **Counter mode:** counts events (rising, falling or both edges) on one of 15 selectable inputs, up to a target value;
- **Timer mode:** measures the time between two events and captures the value;
- **PWM mode:** generates a PWM signal with a selectable prescaler and duty cycle.

## Structure

| File | Role |
|---|---|
| `rtl/top.sv` | Top level: register block, input selection, synchronizer, counter/timer and PWM |
| `rtl/register.sv` | Memory-mapped registers (CTRL0, PWM_MODE, CNT_MODE0/1, counter value, COMMAND, capture value) |
| `rtl/mux16x1.sv` | Selects one of the 15 inputs |
| `rtl/synchroniser.sv`, `rtl/dff.sv` | Synchronizes the selected asynchronous input to the clock |
| `rtl/counter_timer.sv`, `rtl/counter_core.sv` | Edge detection, event counting, timer and capture logic |
| `rtl/pwm.sv`, `rtl/prescaler.sv`, `rtl/register_prescaler.sv`, `rtl/register_pwm.sv`, `rtl/mux4x1_limits.sv`, `rtl/mux2x1.sv` | PWM generation with selectable prescaler |
| `tb/*_tb.sv` | Directed testbenches for the blocks and the top level |

## Register map

| Address | Register | Access |
|---|---|---|
| `0x0` | CTRL0: mode (counter / timer / PWM) | R/W |
| `0x1` | PWM_MODE: prescaler selection, duty-cycle limit | R/W |
| `0x2` | CNT_MODE0: input, trigger and capture selection | R/W |
| `0x3` | CNT_MODE1: target value | R/W |
| `0x4` | Counter value | R |
| `0x5` | COMMAND: clear (bit 0), software trigger (bit 4) | W |
| `0x6` | Capture value and timer status | R |

## Verification

In the second part of the summer school, this design was verified in a UVM environment provided by Infineon,
which I completed (register model, sequences, golden model, checkers, functional coverage) and ran in Cadence Xcelium.
That environment belongs to Infineon and is not published here.

## Context

Summer school exercise based on a specification provided by Infineon. All RTL and testbenches in this repository are my own work.
