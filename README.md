
# SWYNEX-Simulate-testbench — Task 03

## Simulate Testbench

### Description

This project demonstrates simulated digital controller testbench verification for the Swynex Technologies VLSI Design Internship (Curriculum V2 / Task 03).

The objective is to verify the functionality of `rtl/digital_controller.v` (carried forward from Task 02) using a self-checking Verilog testbench (`tb/tb_digital_controller_sim.v`) compiled and executed with Icarus Verilog.

The testbench compares expected outputs against observed `out_y` across all 16 truth-table combinations (`SUMMARY | PASS=16 FAIL=0`), generates VCD waveforms for GTKWave, and records validation evidence.

All sample inputs and test records are synthetic and fictional. No credentials, API keys, or personal records are included.

### Tools

The following tools are used in this project:

| Tool | Purpose |
| --- | --- |
| Windows PowerShell | Command-line operations |
| Visual Studio Code | Code editing and project management |
| Icarus Verilog (`iverilog`) | Verilog compilation |
| VVP (`vvp`) | Running the compiled simulation |
| GTKWave (3.3.100) | Viewing simulation waveforms |
| Python 3 | CSV validation using the standard library |
| Git | Version control |
| GitHub | Public repository hosting |

---

### Steps

#### 1. Prepare Project Files

- Keep the original input files unchanged inside `original/`:
  - `practice-data.csv`
  - `data-dictionary.csv`
  - `validation-template.csv`
- Create working copies inside `working/`:
  - `practice-data_work.csv`
  - `validation-results.csv`
- Add `.gitignore` to exclude:
  - `__pycache__/`
  - `*.py[cod]`
  - `*.vvp`
  - `.DS_Store`
  - `Thumbs.db`
- Preserve missing values instead of silently replacing them.

#### 2. Create the Verilog Testbench

- Reuse `rtl/digital_controller.v` from Task 02.
- Create the self-checking testbench `tb/tb_digital_controller_sim.v`.
- Test all 16 truth-table cases (`T01`–`T16`) plus the reset check (`RST`).
- Compare expected (`exp_y`) and observed (`out_y`) values.
- Print the simulation summary:

```text
SUMMARY | PASS=16 FAIL=0
```

- Generate the waveform file:

```text
evidence/sim_testbench.vcd
```

#### 3. Compile and Run the Simulation

Open the VS Code PowerShell terminal and navigate to the project directory:

```powershell
cd H:\SWYNEX-Simulate-testbench
```

Compile the Verilog design and testbench:

```powershell
iverilog -g2005 -Wall -o .\working\sim_tb.vvp .\rtl\digital_controller.v .\tb\tb_digital_controller_sim.v
```

Run the compiled simulation and save its output:

```powershell
vvp .\working\sim_tb.vvp | Tee-Object -FilePath .\evidence\sim_testbench.log
```

Verify that the simulation completes with:

```text
SUMMARY | PASS=16 FAIL=0
```

#### 4. Perform Validation Checks

Run the pre-simulation validation checks without modifying `original/practice-data.csv`.

The following synthetic test cases are used:

| Test Case | Description | Expected | Observed | Status |
| --- | --- | --- | --- | --- |
| T08 | Normal active pass (`reset=0`, `enable=1`, `input_a=1`, `input_b=1`) | 1 | 1 | PASS |
| SYN_MISS_01 | Missing-input check (`input_b` blank) | INVALID_MISSING | INVALID_MISSING | PASS |
| SYN_VIOL_01 | Constraint-violation check (`input_a=2`, non-binary) | VIOLATION | VIOLATION | PASS |

Record validation results in:

- `working/validation-results.csv`
- `evidence/negative_checks.log`

**Validation Rules:**

- Blank input fields are flagged as `INVALID_MISSING`.
- Non-binary input values are flagged as `VIOLATION`.
- Valid binary inputs are evaluated against the controller specification.
- Original input data must remain unchanged.

#### 5. Inspect Simulation Waveforms

Open the generated VCD file using GTKWave:

```powershell
gtkwave .\evidence\sim_testbench.vcd
```

Inspect the following simulation signals:

| Signal | Description |
| --- | --- |
| `clk` | Clock signal |
| `reset` | Synchronous active-high reset |
| `enable` | Controller enable signal |
| `input_a` | First input |
| `input_b` | Second input |
| `exp_y` | Expected output |
| `out_y` | Observed controller output |
| `pass_cnt` | Number of passing test cases |
| `fail_cnt` | Number of failing test cases |
| `vec[3:0]` | Input combination vector |

The GTKWave waveform screenshot provides visual evidence of simulation activity across the 16 truth-table combinations.

#### GTKWave Simulation Waveform Evidence

![GTKWave Simulation Waveform](evidence/sim_testbench.png)

*Figure 1: GTKWave waveform showing digital controller simulation signals, expected and observed outputs, and testbench counters.*

Save readable waveform and terminal screenshots inside the `evidence/` directory.

Suggested evidence files:

| Filename | Description |
| --- | --- |
| `01_sim_compile_log.png` | Compilation and simulation terminal output |
| `02_gtkwave_signals.webp` | GTKWave waveform screenshot |
| `03_validation_table.png` | Validation results and negative checks |

#### 6. Upload the Project to GitHub

Initialize and manage the project using Git.

Run the following commands in PowerShell:

```powershell
git init
git branch -M main
git add .
git commit -m "Complete Task 03 - Simulate Testbench"
```

Add the GitHub remote repository:

```powershell
git remote add origin https://github.com/affanansarimlg-collab/SWYNEX-Simulate-testbench.git
```

Push the project to GitHub:

```powershell
git push -u origin main
```

For subsequent evidence or README updates, use:

```powershell
git add README.md evidence/
git commit -m "Add GTKWave simulation waveform evidence"
git push origin main
```

Finally:

- Open the public GitHub repository.
- Verify that project files and README are visible.
- Open the repository in an incognito browser window.
- Check repository accessibility and ensure no unnecessary files or sensitive information are published.

---

### Assumptions

The simulation follows these assumptions:

1. The controller uses a rising-edge-triggered clock (`posedge clk`).
2. Reset is synchronous and active-high.
3. Reset has priority over the enable signal.
4. The enable signal is active-high.
5. When `reset = 0` and `enable = 1`, `out_y` reflects `input_a & input_b`.
6. When reset is active or enable is inactive, `out_y` is `0`.
7. Input fields follow the six-column synthetic schema:
   - `case_id`
   - `reset`
   - `enable`
   - `input_a`
   - `input_b`
   - `expected_output`
8. Missing input values are flagged as `INVALID_MISSING` without silent replacement.
9. Non-binary input values are flagged as `VIOLATION`.
10. Original input files in `original/` remain unchanged throughout validation.

---

### Digital Controller Logic

The expected controller behavior is:

| Reset | Enable | Input A | Input B | Expected Output |
| --- | --- | --- | --- | --- |
| 1 | X | X | X | 0 |
| 0 | 0 | X | X | 0 |
| 0 | 1 | 0 | 0 | 0 |
| 0 | 1 | 0 | 1 | 0 |
| 0 | 1 | 1 | 0 | 0 |
| 0 | 1 | 1 | 1 | 1 |

**Verilog Implementation:**

```verilog
if (reset)
    out_y <= 1'b0;
else if (enable)
    out_y <= input_a & input_b;
else
    out_y <= 1'b0;
```

---

### Limitations

#### 1. Behavioral Simulation Only

This project verifies RTL behavior through simulation. ASIC synthesis and gate-level netlist verification are not included.

#### 2. No Static Timing Analysis

Static timing analysis (STA) is not performed.

#### 3. No Physical Timing Modeling

Clock skew, propagation delays, setup time, and hold time are not modeled.

#### 4. No Metastability Analysis

The simulation does not evaluate metastability or other physical hardware effects.

#### 5. External CSV Validation

Missing-input and constraint-violation checks (`SYN_MISS_01`, `SYN_VIOL_01`) are performed externally using Python rather than parsing CSV files directly inside the Verilog testbench.

#### 6. Synthetic Test Data

All test records are fictional and intended only for educational and verification purposes.
