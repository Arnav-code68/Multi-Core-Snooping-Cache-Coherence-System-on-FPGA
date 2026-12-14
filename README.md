# Multi-Core-Snooping-Cache-Coherence-System-on-FPGA



**Electronics Club, IIT Kanpur — Electroverse Winter Project (2026–27)**

A parameterized multi-core snooping cache-coherence hardware system designed from scratch in Verilog and verified in simulation and on FPGA. The system progresses from a single-core direct-mapped write-back cache to a multi-core shared-bus architecture implementing both **MSI** and **MESI** coherence protocols.

---

## Architecture Overview

- **Private L1 Data Caches:** Direct-mapped, write-back, write-allocate caches (`valid`, `dirty`, `tag`, and `data` arrays) controlled by a 5-state FSM (`IDLE`, `LOOKUP`, `WRITEBACK`, `FILL`, `RESPOND`).
- **Coherence Protocols (MSI & MESI):** Hardware state-transition engine supporting `BusRd`, `BusRdX`, `BusUpgr`, and `BusWB` transactions, enforcing the **Single-Writer, Multiple-Readers (SWMR)** invariant.
- **Shared Atomic Bus & Arbiter:** Round-robin bus arbitration with 6-phase atomic bus transactions (`REQUEST`, `GRANT`, `ADDRESS`, `SNOOP`, `DATA`, `DONE`) and snoop-priority resolution.
- **Parameterized Multi-Core Top:** Scales cleanly from 2 to $N$ cores using Verilog `generate` blocks, paired with hardware performance counters (hit rate, coherence misses, invalidations, bus utilization, and AMAT).
- **Verification & Workloads:** Verified against a cycle-accurate Python golden model, cycle-by-cycle SWMR invariant checkers, directed race tests, synthetic sharing traces (private, ping-pong, producer-consumer), and a 1D finite-difference heat-equation boundary-sharing workload.

---

## Project Roadmap (Dec 2026 – Jan 2027)

| Week | Focus | Core Deliverable |
|---|---|---|
| **Week 1** | Hardware fundamentals, Verilog basics & direct-mapped cache lookup | `counter4.v`, `cache_lookup.v`, self-checking testbenches |
| **Week 2** | FSM design, write-back policy & Python golden model | Single-core `cache_ctrl.v`, `memory_model.v`, `cache_model.py` |
| **Week 3** | Stale-data problem, snooping bus, arbiter & MSI protocol | `coherence_logic.v`, `bus_arbiter.v`, 2-core MSI system |
| **Week 4** | MESI extension, SWMR invariant checkers, $N$-core `generate` & FPGA bring-up | 2 & 4-core MESI simulation, state visualizer, UART FPGA run |
| **Week 5** | Performance counters & workloads (Private, Ping-Pong, Producer-Consumer, 1D Heat) | MSI vs. MESI quantitative analysis & plots |

---

## Toolchain Setup

- **Simulation & Waveforms:** [Icarus Verilog (`iverilog`)](https://steveicarus.github.io/iverilog/usage/installation.html) + [GTKWave](https://gtkwave.sourceforge.net/) (or [EDA Playground](https://www.edaplayground.com/) for browser-based simulation)
- **Golden Model & Analysis:** Python 3 with `numpy` and `matplotlib`
- **FPGA Synthesis:** Xilinx Vivado / vendor toolchain for target FPGA deployment

---

## How to Submit Assignments

1. **Fork** this repository to your personal GitHub account (click **Fork** at the top-right) and clone your fork:
   ```bash
   git clone [https://github.com/](https://github.com/)<your-username>/Multi-Core-Snooping-Cache-Coherence-System-on-FPGA.git
   cd Multi-Core-Snooping-Cache-Coherence-System-on-FPGA
   git remote add upstream [https://github.com/ElectronicsClub-IITK/Multi-Core-Snooping-Cache-Coherence-System-on-FPGA.git](https://github.com/ElectronicsClub-IITK/Multi-Core-Snooping-Cache-Coherence-System-on-FPGA.git)
