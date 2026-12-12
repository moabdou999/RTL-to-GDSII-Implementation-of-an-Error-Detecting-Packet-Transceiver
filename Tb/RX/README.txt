RX verification environment (MATLAB + SystemVerilog)

1. Put your existing rx.v and rx_parity_checker.v in this directory.
2. Set MATLAB current folder to this directory. Communications Toolbox required.
3. Run run_matlab. This generates test_vectors.txt and expected.txt.
4. Set QuestaSim working directory to this directory and execute: do run.do
   If RTL files use .sv, edit the vlog line in run.do.

MATLAB files:
  parity_check.m: built-in encode(), XOR parity, no error correction.
  rx_fsm.m: persistent state and data registers; one call per clock edge.
  rx_model.m: combines checker and FSM.
  rx_reference.m: reads stimulus, resets persistent state, writes expected rows.
  generate_vectors.m: directed, exhaustive clean and header/payload error positions,
                     randomized packet sequences.
  run_matlab.m: runs generator then reference.

Input columns (no header): rst_n rx_link_in (binary, 15 bits)
Expected columns (no header): cycle syndrome word_err state rx_data rx_valid rx_error
All expected hardware values binary; cycle decimal.
TB drives at falling edge, checks syndrome/word_err 1 ns later, then checks
state and registered outputs 1 ns after rising edge. Clock period 10 ns.

Assumptions: provided rx module, combinational parity checker, syndrome [S3:S0],
state IDLE=0 RECEIVE=1. Reset vectors model sampled behavior, not every possible
asynchronous reset timing. A bad header followed by a header-valued payload can
cause false synchronization; reference deliberately predicts current RTL behavior.
PASS verifies agreement, not absence of that protocol limitation.
No MATLAB or QuestaSim execution was performed here. Generated vector files are
created locally by MATLAB, not included as fabricated MATLAB results.
