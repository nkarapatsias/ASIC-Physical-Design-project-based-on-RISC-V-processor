# RISC-V ASIC Physical Design Flow

## Overview
This repository contains a complete ASIC implementation flow—from post-RTL synthesis all the way to a tapeout-ready layout (GDSII). The core design being implemented is a **RISC-V processor**. 

Rather than a single, static script, this project is structured as a series of **practical exercises**. Each exercise introduces different design requirements, constraints, and parameters (such as optimizing for high speed, low power, or tight area), providing a comprehensive hands-on guide to the physical design lifecycle.

## Tools Used
This flow is built around industry-standard electronic design automation (EDA) software:
* **Logic Synthesis:** Cadence Genus
* **Place and Route (P&R):** Cadence Innovus
* *(Note: Ensure you have the proper licenses and tool binaries sourced in your environment before running the scripts).*

## The ASIC Design Flow
The scripts and exercises in this repository cover the standard physical design stages:
1.  **Synthesis (Genus):** Translating the RISC-V RTL into a mapped gate-level netlist using target standard cell libraries.
2.  **Floorplanning (Innovus):** Defining the die/core boundaries, placing macros (e.g., SRAM), and building the power delivery network (PDN).
3.  **Placement:** Placing standard cells while minimizing wirelength, routing congestion, and meeting basic timing.
4.  **Clock Tree Synthesis (CTS):** Building a balanced clock distribution network to minimize skew and insertion delay.
5.  **Routing:** Global and detailed routing of all signal nets, resolving any DRC violations.

## Repository Structure
```text
├── docs/                  # Documentation, block diagrams, and reference materials
├── rtl/                   # Base RISC-V Verilog/SystemVerilog source files
├── exercises/             # The core of the repository
│   ├── ex01_baseline/     # Standard flow with relaxed constraints
│   ├── ex02_high_speed/   # Aggressive timing constraints and optimizations
│   ├── ex03_low_area/     # High-density utilization targets
│   └── ...
├── scripts/               # Global TCL procedures and common configurations
└── libs/                  # (Placeholder) Technology LEF/LIB files and constraints
