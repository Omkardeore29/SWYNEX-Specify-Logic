# Digital Controller — VLSI Internship Task 01

## 1\. Objective

Specify the logic for a simulated digital controller and provide a truth table,
clock/reset assumptions, validation evidence, and a reproducible workflow.

## 2\. Supplied inputs

The original `practice-data.csv`, `data-dictionary.csv`, and `validation-template.csv` files are preserved unchanged in the repository root directory.
The practice dataset contains 16 records with fields:
`case\_id`, `reset`, `enable`, `input\_a`, `input\_b`, `expected\_output`.
The data dictionary describes these as fictional practice values; it does
not specify physical units or timing semantics.

## 3\. Logic inferred from supplied data

Across all 16 supplied rows, `expected\_output` matches:

&#x20;   output\_next = NOT reset AND enable AND input\_a AND input\_b


Equivalent Boolean expression:

&#x20;   Y\_next = reset' · enable · input\_a · input\_b


`reset` is treated as active-high because every supplied row with reset=1
has expected\_output=0. `enable` is treated as an output qualifier, not a
clock-enable/hold control, because rows with enable=0 expect output 0.

## 4\. Clock/reset assumptions (design decisions)

The CSV does not specify a clock or reset timing. For a concrete RTL
implementation, this submission assumes:

* `clk` is the controller clock; state/output updates on `posedge clk`.
* `reset` is synchronous and active-high; when sampled high at a rising
edge, `output\_y` becomes 0.
* When reset is low, `output\_y` is registered to
`enable \& input\_a \& input\_b` at the rising edge.
* Output holds its previous registered value between rising edges.
* Inputs are assumed stable around the active clock edge (setup/hold
requirements are outside this functional-level task).

These are documented assumptions, not facts supplied by the CSV.

## 5\. Truth table

See `truth\_table.csv`. It lists all 16 combinations of the four 1-bit
inputs. Output is 1 only for reset=0, enable=1, input\_a=1, input\_b=1.

## 6\. Validation and evidence

* `practice\_data\_validation.csv`: checks the inferred equation against
all 16 supplied records.
* `validation\_results.csv`: completed copy of the supplied validation
template. It includes a normal case and two clearly labeled synthetic
negative tests.
* `validation\_evidence.txt`: captured output from `validate\_logic.py`.
* `tb\_digital\_controller.v`: directed Verilog testbench source for use with
a Verilog simulator. The current evidence log is from the Python
reference-model validation, not a claimed HDL simulator run.

## 7\. Reproduce

From this folder, run:

&#x20;   python validate\_logic.py


To run the RTL testbench where Icarus Verilog is installed:

&#x20;   iverilog -o controller\_sim digital\_controller.v tb\_digital\_controller.v
    vvp controller\_sim


## 8\. Limitations

* The practice data has only binary values and does not define behavior
for missing or out-of-range values; this submission rejects such inputs
in its validation script rather than inventing defaults.
* Clock frequency, asynchronous reset behavior, reset pulse width,
metastability, timing constraints, and physical implementation are not
specified or verified.
* The design is a small simulated logic example, not a production-ready
controller.
* Synthetic negative tests are explicitly labeled; no real client data
or external inputs were used.



Clock and Reset Assumptions



1\. Clock: The controller operates on the positive edge (posedge) of the clock.

2\. Reset: Synchronous active-high reset.

3\. When reset = 1, the output is set to 0.

4\. When reset = 0, the output depends on enable, input\_a and input\_b.

5\. The output is stored in a register.

6\. The output becomes 1 only when enable = 1, input\_a = 1 and input\_b = 1, with reset = 0.



Boolean Expression:



Y\_next = NOT reset AND enable AND input\_a AND input\_b

