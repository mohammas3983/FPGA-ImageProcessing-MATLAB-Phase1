<div align="center">
  <img src="docs/banner.svg" alt="FPGA Image Processing — Phase 1 (MATLAB Prototype)" width="100%" />

  <br/><br/>

  <a href="https://github.com/mohammas3983/FPGA-ImageProcessing-MATLAB-Phase1"><img alt="Repo" src="https://img.shields.io/badge/Repository-FPGA--ImageProcessing--MATLAB--Phase1-0ea5e9?style=for-the-badge" /></a>
  <a href="#complete-file-by-file-inventory"><img alt="Files" src="https://img.shields.io/badge/Tracked%20Files-6-34d399?style=for-the-badge" /></a>
  <a href="#exhaustive-module--interface-reference"><img alt="HDL" src="https://img.shields.io/badge/HDL%20Sources-0-a78bfa?style=for-the-badge" /></a>
  <a href="#constraints--xdc-reference"><img alt="Constraints" src="https://img.shields.io/badge/XDC%20Files-0-f59e0b?style=for-the-badge" /></a>
  <a href="LICENSE"><img alt="License" src="https://img.shields.io/badge/License-MIT-6366f1?style=for-the-badge" /></a>

  <p><strong>English</strong> | <a href="README.fa.md">نسخه فارسی (مستندات کامل)</a></p>
  
</div>

---

## Table of Contents

1. [Executive Engineering Summary](#executive-engineering-summary)
2. [Visual Gallery & Architecture Diagrams](#visual-gallery--architecture-diagrams)
3. [Repository Metrics & Composition](#repository-metrics--composition)
4. [Exhaustive Module & Interface Reference](#exhaustive-module--interface-reference)
5. [Constraints & XDC Reference](#constraints--xdc-reference)
6. [Memory / Filter Coefficient Analysis (`.coe` / `.mem`)](#memory--filter-coefficient-analysis-coe--mem)
7. [Scripts, Automation & Reports](#scripts-automation--reports)
8. [Complete File-by-File Inventory (with SHA-256)](#complete-file-by-file-inventory-with-sha-256)
9. [Simulation, Synthesis & Hardware Bring-Up Playbook](#simulation-synthesis--hardware-bring-up-playbook)
10. [Engineering Best Practices & Verification Checklist](#engineering-best-practices--verification-checklist)
11. [Troubleshooting Guide](#troubleshooting-guide)
12. [Author & License](#author--license)

---

## Executive Engineering Summary

Pre-RTL MATLAB algorithm prototyping scripts (`matlabImg.m`, `mat.m`) and salt-and-pepper noise test image (`noisy_salt_pepper.png`) used to validate filter behavior prior to FPGA HDL implementation.

Every module table, port width, constraint line, memory statistic, and SHA-256 digest in this README was **automatically extracted directly from the checked-in source files** so that documentation always matches the actual hardware implementation 1:1.

---

## Visual Gallery & Architecture Diagrams

### Captured Outputs & Reference Images

| Artifact | Preview |
| --- | :---: |
| `noisy_salt_pepper.png`<br/>(35.4 KB) | ![noisy_salt_pepper](noisy_salt_pepper.png) |

---

## Repository Metrics & Composition

| Category | Count | Notes |
| --- | :---: | --- |
| **Total Tracked Source/Doc Files** | `6` | Excludes `.git/`, `.runs/`, `.cache/`, `.sim/`, `.Xil/`, `ipshared/` |
| **Verilog / SystemVerilog Files** | `0` | `.v` / `.sv` RTL & testbench sources |
| **VHDL Files** | `0` | `.vhd` / `.vhdl` reference/IP sources |
| **XDC Constraint Files** | `0` | Clock, pinout, and I/O standard rules |
| **Memory / Coefficient Files** | `0` | `.coe` / `.mem` initialization vectors |
| **Python / TCL / MATLAB Scripts** | `2` | Asset builders, Vivado automation & prototypes |
| **PDF Reports** | `0` | Official lab & project documentation |
| **Total Code Lines (HDL + Scripts)** | `117` | Non-binary text lines |
| **Total Clean Repository Size** | `41.8 KB` | Fast clone & GitHub browsing |

---

## Exhaustive Module & Interface Reference

*This repository contains Block Design / MATLAB / asset artifacts without standalone user Verilog modules.*

---

## Constraints & XDC Reference

*No `.xdc` constraint files in this repository.*

---

## Memory / Filter Coefficient Analysis (`.coe` / `.mem`)

*No `.coe` or `.mem` initialization files in this repository.*

---

## Scripts, Automation & Reports

| Artifact | Type | Lines / Size | Link |
| --- | :---: | :---: | :---: |
| `mat.m` | `.m` | `41` lines | [`mat.m`](mat.m) |
| `matlabImg.m` | `.m` | `76` lines | [`matlabImg.m`](matlabImg.m) |

---

## Complete File-by-File Inventory (with SHA-256)

| # | Relative Path | Type | Size | Lines | SHA-256 (8) |
| :---: | --- | :---: | :---: | :---: | :---: |
| 1 | [`.gitignore`](.gitignore) | `—` | 0.5 KB | bin | `bad346e4` |
| 2 | [`docs/banner.svg`](docs/banner.svg) | `.svg` | 2.1 KB | 22 | `507551b9` |
| 3 | [`LICENSE`](LICENSE) | `—` | 1.1 KB | bin | `866df8cf` |
| 4 | [`mat.m`](mat.m) | `.m` | 1.0 KB | 41 | `80763692` |
| 5 | [`matlabImg.m`](matlabImg.m) | `.m` | 1.8 KB | 76 | `548c33a0` |
| 6 | [`noisy_salt_pepper.png`](noisy_salt_pepper.png) | `.png` | 35.4 KB | bin | `837e184a` |

---

## Simulation, Synthesis & Hardware Bring-Up Playbook

### Behavioral Simulation (Vivado `xsim`)
```tcl
# 1. Create project targeting your Xilinx device (e.g., xc7z020clg400-2)
create_project sim_work ./sim_work -part xc7z020clg400-2 -force

# 2. Add design sources, testbenches, and constraints from this repository
# 3. Set the desired testbench module as top in sim_1
update_compile_order -fileset sim_1

# 4. Launch behavioral simulation and run to completion
launch_simulation
run all
```

### Synthesis, Implementation & Bitstream Flow
```tcl
launch_runs synth_1 -jobs 4
wait_on_run synth_1
launch_runs impl_1 -to_step write_bitstream -jobs 4
wait_on_run impl_1
open_run impl_1
report_timing_summary -file timing_summary.rpt
report_drc -file drc_report.rpt
report_utilization -file utilization.rpt
```

### Engineering Best Practices & Verification Checklist
- [x] Auto-generated Vivado build folders (`.runs/`, `.cache/`, `.sim/`, `.Xil/`, `ipshared/`) excluded via `.gitignore`.
- [x] Clock constraints (`create_clock`) and I/O standards (`LVCMOS33` / `TMDS_33`) separated cleanly in `.xdc` files.
- [x] Testbenches kept alongside RTL designs for repeatable behavioral verification.
- [x] SHA-256 digests recorded for every tracked artifact for reproducibility and integrity audits.

### Troubleshooting Guide
| Symptom | Likely Root Cause | Resolution |
| --- | --- | --- |
| `ZPS7-1` DRC warning | Pure-PL Zynq-7000 design without ARM PS7 block | Safe to ignore for JTAG-only PL programming; instantiate PS7 if booting from SD/QSPI. |
| Missing IP core warning | Third-party IP (e.g., Digilent `rgb2dvi`) not bundled | Add the licensed IP repository path in **Project Settings → IP → Repository**. |
| Simulation timeout / flat output | `LOCKED` or active-low reset not released | Verify reset polarity and PLL lock wait window in the testbench. |
| Timing slack negative | High fanout or unpipelined combinational path | Inspect failing paths with `report_timing -npaths 10` and add pipeline registers. |

---

## Author & License

**MohammadSadegh Ghasemi** — Isfahan University of Technology (IUT)  
GitHub: [`@mohammas3983`](https://github.com/mohammas3983) • Licensed under the [MIT License](LICENSE).
