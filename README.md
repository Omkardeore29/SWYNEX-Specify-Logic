# Digital Controller — VLSI Internship Task 01

## 1. Objective
Specify the logic for a simulated digital controller and provide a truth table,
clock/reset assumptions, validation evidence, and a reproducible workflow.

## 2. Supplied inputs
The original `practice-data.csv`, `data-dictionary.csv`, and `validation-template.csv` files are preserved unchanged in the repository root directory.
The practice dataset contains 16 records with fields:
`case_id`, `reset`, `enable`, `input_a`, `input_b`, `expected_output`.
The data dictionary describes these as fictional practice values; it does
not specify physical units or timing semantics.

## 3. Logic inferred from supplied data
Across all 16 supplied rows, `expected_output` matches:

    output_next = NOT reset AND enable AND input_a AND input_b

Equivalent Boolean expression:

    Y_next = reset' · enable · input_a · input_b

`reset` is treated as active-high because every supplied row with reset=1
has expected_output=0. `enable` is treated as an output qualifier, not a
clock-enable/hold control, because rows with enable=0 expect output 0.

## 4. Clock/reset assumptions (design decisions)
The CSV does not specify a clock or reset timing. For a concrete RTL
implementation, this submission assumes:
- `clk` is the controller clock; state/output updates on `posedge clk`.
- `reset` is synchronous and active-high; when sampled high at a rising
  edge, `output_y` becomes 0.
- When reset is low, `output_y` is registered to
  `enable & input_a & input_b` at the rising edge.
- Output holds its previous registered value between rising edges.
- Inputs are assumed stable around the active clock edge (setup/hold
  requirements are outside this functional-level task).

These are documented assumptions, not facts supplied by the CSV.

## 5. Truth table
See `truth_table.csv`. It lists all 16 combinations of the four 1-bit
inputs. Output is 1 only for reset=0, enable=1, input_a=1, input_b=1.

## 6. Validation and evidence
- `practice_data_validation.csv`: checks the inferred equation against
  all 16 supplied records.
- `validation_results.csv`: completed copy of the supplied validation
  template. It includes a normal case and two clearly labeled synthetic
  negative tests.
- `validation_evidence.txt`: captured output from `validate_logic.py`.
- `tb_digital_controller.v`: directed Verilog testbench source for use with
  a Verilog simulator. The current evidence log is from the Python
  reference-model validation, not a claimed HDL simulator run.

## 7. Reproduce
From this folder, run:

    python validate_logic.py

To run the RTL testbench where Icarus Verilog is installed:

    iverilog -o controller_sim digital_controller.v tb_digital_controller.v
    vvp controller_sim

## 8. Limitations
- The practice data has only binary values and does not define behavior
  for missing or out-of-range values; this submission rejects such inputs
  in its validation script rather than inventing defaults.
- Clock frequency, asynchronous reset behavior, reset pulse width,
  metastability, timing constraints, and physical implementation are not
  specified or verified.
- The design is a small simulated logic example, not a production-ready
  controller.
- Synthetic negative tests are explicitly labeled; no real client data
  or external inputs were used.
