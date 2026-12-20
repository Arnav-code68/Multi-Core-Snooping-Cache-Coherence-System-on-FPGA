# Assignment 1

**Name:** Arnav Shukla  
**Roll number:** 260179

## HDLBits exercises

I completed the listed exercises on HDLBits. My progress screenshot is saved as `hdlbits_progress_260179.png`.

Exercises covered:

- Verilog Basics: Declaring wires, 7458 chip, Vectors in more detail, Vector part select, Vector concatenation operator
- Vectors: Replication operator, Connecting ports by name, Three modules, Modules and vectors, Adder 2
- Modules Hierarchy & Procedures: Always blocks (combinational), Always blocks (clocked), If statement latches, Case statement, Avoiding latches

## Four-bit counter

I wrote `counter4.v` as a four-bit up-counter with a synchronous, active-high reset and an enable input. On a rising clock edge, reset clears the count. If reset is low and enable is high, the count increments; if enable is low, the count holds. Since the output is four bits wide, it wraps from 15 back to 0.

In `tb_counter4.v`, I assert reset, count for several cycles, disable the counter to check that the value holds, enable it again to observe rollover, and assert reset once more. The testbench writes its signals to `counter4.vcd`.

I compiled and ran the counter simulation with:

```sh
iverilog -g2012 -o counter4.vvp counter4.v tb_counter4.v
vvp counter4.vvp
```

I opened `counter4.vcd` in GTKWave and captured `clk`, `rst`, `en`, and `q` in `counter4.png`.

## Two-way switch

I implemented the two-way switch with an XOR gate in `two_way_switch.v`. The output is high when the two switch inputs have different values. `tb_two_way_switch.v` tests all four input combinations and writes `two_way_switch.vcd`.

```sh
iverilog -g2012 -o two_way_switch.vvp two_way_switch.v tb_two_way_switch.v
vvp two_way_switch.vvp
```

I opened the trace in GTKWave and saved the view of `sw1`, `sw2`, and `light` as `two_way_switch.png`.

## Mini ALU

In `mini_alu.v`, I used a case statement to select four-bit addition, subtraction, AND, or XOR using `op`. The `zero` output is high when `result` is zero. The testbench tries each operation, includes a zero-result case, and checks addition wraparound. It writes `mini_alu.vcd`.

```sh
iverilog -g2012 -o mini_alu.vvp mini_alu.v tb_mini_alu.v
vvp mini_alu.vvp
```

I opened the trace in GTKWave and saved the view of `a`, `b`, `op`, `result`, and `zero` as `mini_alu.png`.
