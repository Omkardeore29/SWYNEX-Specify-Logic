import csv

INPUT = "input_originals/practice-data.csv"

def validate_binary(value, field):
    if value not in ("0", "1"):
        raise ValueError(f"{field} must be 0 or 1; received {value!r}")
    return int(value)

def controller(reset, enable, input_a, input_b):
    # Combinational next-state equation; registered in Verilog at posedge clk.
    return int((not reset) and enable and input_a and input_b)

passed = 0
with open(INPUT, newline="") as f:
    for row in csv.DictReader(f):
        vals = {k: validate_binary(row[k], k)
                for k in ("reset", "enable", "input_a", "input_b")}
        observed = controller(**vals)
        expected = int(row["expected_output"])
        assert observed == expected, (row["case_id"], expected, observed)
        passed += 1
print(f"Practice-data validation: PASS ({passed}/16 records)")

# Negative validation: missing input is rejected, not silently replaced.
try:
    validate_binary("", "input_a")
    raise AssertionError("Missing input was not rejected")
except ValueError as e:
    print(f"Missing-input test: PASS ({e})")

# Negative validation: out-of-domain value is rejected.
try:
    validate_binary("2", "input_a")
    raise AssertionError("Out-of-range input was not rejected")
except ValueError as e:
    print(f"Constraint-violation test: PASS ({e})")
