TX verification environment (MATLAB + SystemVerilog)

1. Set MATLAB current folder to this directory. Communications Toolbox required.
2. Run run_matlab. This generates test_vectors.txt and expected.txt.
3. Set QuestaSim working directory to this directory and execute: do run.do
   The RTL is ../../rtl/tx.sv.

MATLAB files:
  parity_gen.m: parity from the built-in encode(); the bit ordering of encode() is
                matched once against the project parity equations.
  tx_model.m: FSM and link word; one call per clock edge.
  tx_reference.m: reads stimulus, writes expected rows.
  generate_vectors.m: directed, all 2048 payloads, and random vectors.
  run_matlab.m: runs generator then reference.

Input columns (no header): rst_n tx_start tx_data (binary, 11 bits)
Expected columns (no header): cycle tx_link_out (binary, 15 bits) tx_busy state
state: IDLE=0 HEADER=1 PAYLOAD=2

TB drives at the falling edge and checks 1 ns after the rising edge. Clock period 10 ns.
No MATLAB or QuestaSim execution was performed here.
