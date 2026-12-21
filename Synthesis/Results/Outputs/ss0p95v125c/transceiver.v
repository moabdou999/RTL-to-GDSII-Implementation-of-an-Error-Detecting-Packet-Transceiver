
module tx ( clk, rst_n, tx_start, tx_data, tx_busy, tx_link_out );
  input [10:0] tx_data;
  output [14:0] tx_link_out;
  input clk, rst_n, tx_start;
  output tx_busy;
  wire   current_state_1_, n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12,
         n13, n14, n15, n16, n17, n18, n19, n20, n21, n22, n23, n24, n25, n26,
         n27, n28, n29, n30, n31, n32, n33, n34, n35, n36, n37, n38, n39, n40,
         n41, n42, n43, n44, n45, n46, n47, n48, n49, n50, n51, n52, n53, n54,
         n55, n56, n57;
  wire   [10:0] data_reg;

  DFFR_X1 current_state_reg_0_ ( .D(n24), .CK(clk), .RN(rst_n), .QN(n25) );
  DFFR_X1 current_state_reg_1_ ( .D(n57), .CK(clk), .RN(rst_n), .Q(
        current_state_1_) );
  XOR2_X1 U57 ( .A(n30), .B(n31), .Z(n29) );
  XOR2_X1 U58 ( .A(n33), .B(n34), .Z(n32) );
  XOR2_X1 U59 ( .A(n31), .B(n35), .Z(n34) );
  XOR2_X1 U60 ( .A(n38), .B(n39), .Z(n37) );
  XOR2_X1 U61 ( .A(n40), .B(n28), .Z(n39) );
  XOR2_X1 U62 ( .A(n43), .B(n44), .Z(n42) );
  XOR2_X1 U63 ( .A(n30), .B(n35), .Z(n44) );
  DFFR_X1 data_reg_reg_10_ ( .D(n2), .CK(clk), .RN(rst_n), .Q(data_reg[10]), 
        .QN(n1) );
  DFFR_X1 data_reg_reg_9_ ( .D(n4), .CK(clk), .RN(rst_n), .Q(data_reg[9]), 
        .QN(n3) );
  DFFR_X1 data_reg_reg_5_ ( .D(n12), .CK(clk), .RN(rst_n), .Q(data_reg[5]), 
        .QN(n11) );
  DFFR_X1 data_reg_reg_1_ ( .D(n20), .CK(clk), .RN(rst_n), .Q(data_reg[1]), 
        .QN(n19) );
  DFFR_X1 data_reg_reg_0_ ( .D(n22), .CK(clk), .RN(rst_n), .Q(data_reg[0]), 
        .QN(n21) );
  DFFR_X1 data_reg_reg_6_ ( .D(n10), .CK(clk), .RN(rst_n), .Q(data_reg[6]), 
        .QN(n9) );
  DFFR_X1 data_reg_reg_4_ ( .D(n14), .CK(clk), .RN(rst_n), .Q(data_reg[4]), 
        .QN(n13) );
  DFFR_X1 data_reg_reg_8_ ( .D(n6), .CK(clk), .RN(rst_n), .Q(data_reg[8]), 
        .QN(n5) );
  DFFR_X1 data_reg_reg_7_ ( .D(n8), .CK(clk), .RN(rst_n), .Q(data_reg[7]), 
        .QN(n7) );
  DFFR_X1 data_reg_reg_3_ ( .D(n16), .CK(clk), .RN(rst_n), .Q(data_reg[3]), 
        .QN(n15) );
  DFFR_X1 data_reg_reg_2_ ( .D(n18), .CK(clk), .RN(rst_n), .Q(data_reg[2]), 
        .QN(n17) );
  INV_X1 U3 ( .A(n57), .ZN(n23) );
  OAI21_X1 U4 ( .B1(n37), .B2(n26), .A(n23), .ZN(tx_link_out[1]) );
  OAI21_X1 U5 ( .B1(n32), .B2(n26), .A(n23), .ZN(tx_link_out[2]) );
  OAI21_X1 U6 ( .B1(n27), .B2(n26), .A(n23), .ZN(tx_link_out[3]) );
  XNOR2_X1 U7 ( .A(n28), .B(n29), .ZN(n27) );
  NOR2_X1 U8 ( .A1(n42), .A2(n26), .ZN(tx_link_out[0]) );
  INV_X1 U9 ( .A(n46), .ZN(n24) );
  NAND2_X1 U10 ( .A1(n23), .A2(n26), .ZN(tx_busy) );
  NOR2_X1 U11 ( .A1(n26), .A2(n17), .ZN(tx_link_out[6]) );
  NOR2_X1 U12 ( .A1(n26), .A2(n13), .ZN(tx_link_out[8]) );
  NAND2_X1 U13 ( .A1(current_state_1_), .A2(n25), .ZN(n26) );
  OAI21_X1 U14 ( .B1(n26), .B2(n15), .A(n23), .ZN(tx_link_out[7]) );
  OAI21_X1 U15 ( .B1(n26), .B2(n7), .A(n23), .ZN(tx_link_out[11]) );
  OAI21_X1 U16 ( .B1(n26), .B2(n21), .A(n23), .ZN(tx_link_out[4]) );
  XNOR2_X1 U17 ( .A(data_reg[7]), .B(data_reg[8]), .ZN(n43) );
  OAI21_X1 U18 ( .B1(n26), .B2(n19), .A(n23), .ZN(tx_link_out[5]) );
  OAI21_X1 U19 ( .B1(n26), .B2(n11), .A(n23), .ZN(tx_link_out[9]) );
  XNOR2_X1 U20 ( .A(n19), .B(data_reg[2]), .ZN(n40) );
  XNOR2_X1 U21 ( .A(data_reg[6]), .B(n13), .ZN(n28) );
  XNOR2_X1 U22 ( .A(data_reg[2]), .B(n36), .ZN(n33) );
  XNOR2_X1 U23 ( .A(n3), .B(data_reg[4]), .ZN(n36) );
  OAI21_X1 U24 ( .B1(n26), .B2(n9), .A(n23), .ZN(tx_link_out[10]) );
  XNOR2_X1 U25 ( .A(n11), .B(data_reg[3]), .ZN(n35) );
  XNOR2_X1 U26 ( .A(n1), .B(data_reg[7]), .ZN(n31) );
  XNOR2_X1 U27 ( .A(n21), .B(n40), .ZN(n30) );
  NOR2_X1 U28 ( .A1(n25), .A2(current_state_1_), .ZN(n57) );
  XNOR2_X1 U29 ( .A(data_reg[3]), .B(n41), .ZN(n38) );
  XNOR2_X1 U30 ( .A(n3), .B(data_reg[8]), .ZN(n41) );
  OAI21_X1 U31 ( .B1(n26), .B2(n1), .A(n23), .ZN(tx_link_out[14]) );
  OAI21_X1 U32 ( .B1(n26), .B2(n5), .A(n23), .ZN(tx_link_out[12]) );
  OAI21_X1 U33 ( .B1(n26), .B2(n3), .A(n23), .ZN(tx_link_out[13]) );
  NAND2_X1 U34 ( .A1(tx_start), .A2(n25), .ZN(n46) );
  INV_X1 U35 ( .A(n56), .ZN(n22) );
  AOI22_X1 U36 ( .A1(n24), .A2(tx_data[0]), .B1(n46), .B2(data_reg[0]), .ZN(
        n56) );
  INV_X1 U37 ( .A(n55), .ZN(n20) );
  AOI22_X1 U38 ( .A1(n24), .A2(tx_data[1]), .B1(n46), .B2(data_reg[1]), .ZN(
        n55) );
  INV_X1 U39 ( .A(n54), .ZN(n18) );
  AOI22_X1 U40 ( .A1(n24), .A2(tx_data[2]), .B1(n46), .B2(data_reg[2]), .ZN(
        n54) );
  INV_X1 U41 ( .A(n53), .ZN(n16) );
  AOI22_X1 U42 ( .A1(n24), .A2(tx_data[3]), .B1(n46), .B2(data_reg[3]), .ZN(
        n53) );
  INV_X1 U43 ( .A(n52), .ZN(n14) );
  AOI22_X1 U44 ( .A1(n24), .A2(tx_data[4]), .B1(n46), .B2(data_reg[4]), .ZN(
        n52) );
  INV_X1 U45 ( .A(n51), .ZN(n12) );
  AOI22_X1 U46 ( .A1(n24), .A2(tx_data[5]), .B1(n46), .B2(data_reg[5]), .ZN(
        n51) );
  INV_X1 U47 ( .A(n50), .ZN(n10) );
  AOI22_X1 U48 ( .A1(n24), .A2(tx_data[6]), .B1(n46), .B2(data_reg[6]), .ZN(
        n50) );
  INV_X1 U49 ( .A(n49), .ZN(n8) );
  AOI22_X1 U50 ( .A1(n24), .A2(tx_data[7]), .B1(n46), .B2(data_reg[7]), .ZN(
        n49) );
  INV_X1 U51 ( .A(n48), .ZN(n6) );
  AOI22_X1 U52 ( .A1(n24), .A2(tx_data[8]), .B1(n46), .B2(data_reg[8]), .ZN(
        n48) );
  INV_X1 U53 ( .A(n47), .ZN(n4) );
  AOI22_X1 U54 ( .A1(n24), .A2(tx_data[9]), .B1(n46), .B2(data_reg[9]), .ZN(
        n47) );
  INV_X1 U55 ( .A(n45), .ZN(n2) );
  AOI22_X1 U56 ( .A1(n24), .A2(tx_data[10]), .B1(n46), .B2(data_reg[10]), .ZN(
        n45) );
endmodule


module rx_parity_checker ( rx_word, syndrome, word_err );
  input [14:0] rx_word;
  output [3:0] syndrome;
  output word_err;
  wire   n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16,
         n17, n18;

  XOR2_X1 U12 ( .A(n3), .B(n4), .Z(n2) );
  XOR2_X1 U13 ( .A(n7), .B(n8), .Z(n6) );
  XOR2_X1 U14 ( .A(rx_word[13]), .B(rx_word[11]), .Z(n8) );
  XOR2_X1 U15 ( .A(n9), .B(n10), .Z(n5) );
  XOR2_X1 U16 ( .A(rx_word[8]), .B(rx_word[6]), .Z(n10) );
  XOR2_X1 U17 ( .A(rx_word[13]), .B(n13), .Z(n12) );
  XOR2_X1 U18 ( .A(rx_word[7]), .B(rx_word[1]), .Z(n13) );
  XOR2_X1 U19 ( .A(n14), .B(n4), .Z(n11) );
  XOR2_X1 U20 ( .A(rx_word[8]), .B(rx_word[10]), .Z(n4) );
  XOR2_X1 U21 ( .A(n3), .B(n7), .Z(n17) );
  XOR2_X1 U22 ( .A(rx_word[7]), .B(rx_word[9]), .Z(n7) );
  XOR2_X1 U23 ( .A(rx_word[6]), .B(rx_word[5]), .Z(n15) );
  OR4_X1 U1 ( .A1(syndrome[3]), .A2(syndrome[2]), .A3(syndrome[1]), .A4(
        syndrome[0]), .ZN(word_err) );
  XNOR2_X1 U2 ( .A(n5), .B(n6), .ZN(syndrome[2]) );
  XNOR2_X1 U3 ( .A(n1), .B(n2), .ZN(syndrome[3]) );
  XNOR2_X1 U4 ( .A(n11), .B(n12), .ZN(syndrome[1]) );
  XNOR2_X1 U5 ( .A(rx_word[14]), .B(rx_word[2]), .ZN(n9) );
  XNOR2_X1 U6 ( .A(rx_word[12]), .B(n15), .ZN(n14) );
  XNOR2_X1 U7 ( .A(n18), .B(n15), .ZN(n3) );
  XNOR2_X1 U8 ( .A(rx_word[11]), .B(rx_word[4]), .ZN(n18) );
  XNOR2_X1 U9 ( .A(rx_word[14]), .B(rx_word[3]), .ZN(n1) );
  XNOR2_X1 U10 ( .A(n16), .B(n17), .ZN(syndrome[0]) );
  XNOR2_X1 U11 ( .A(rx_word[12]), .B(rx_word[0]), .ZN(n16) );
endmodule


module rx ( clk, rst_n, rx_link_in, rx_data, rx_valid, rx_error );
  input [14:0] rx_link_in;
  output [10:0] rx_data;
  input clk, rst_n;
  output rx_valid, rx_error;
  wire   word_err, state, N10, N11, n1, n2, n3, n4, n5, n6, n7, n8, n9, n100,
         n110, n12, n13, n14, n15, n16, n17, n18, n19, n20, n21, n22, n23, n24,
         n25, n26, n27, n28, n29, n30, n31, n32, n33, n34, n35, n36, n37, n38,
         n39, n40, n41, n42, SYNOPSYS_UNCONNECTED_1, SYNOPSYS_UNCONNECTED_2,
         SYNOPSYS_UNCONNECTED_3, SYNOPSYS_UNCONNECTED_4;

  rx_parity_checker parity_checker ( .rx_word(rx_link_in), .syndrome({
        SYNOPSYS_UNCONNECTED_1, SYNOPSYS_UNCONNECTED_2, SYNOPSYS_UNCONNECTED_3, 
        SYNOPSYS_UNCONNECTED_4}), .word_err(word_err) );
  DFFR_X1 rx_error_reg ( .D(N10), .CK(clk), .RN(rst_n), .Q(rx_error) );
  DFFR_X1 rx_data_reg_10_ ( .D(n40), .CK(clk), .RN(rst_n), .Q(rx_data[10]) );
  DFFR_X1 rx_data_reg_9_ ( .D(n39), .CK(clk), .RN(rst_n), .Q(rx_data[9]) );
  DFFR_X1 rx_data_reg_8_ ( .D(n38), .CK(clk), .RN(rst_n), .Q(rx_data[8]) );
  DFFR_X1 rx_data_reg_7_ ( .D(n37), .CK(clk), .RN(rst_n), .Q(rx_data[7]) );
  DFFR_X1 rx_data_reg_6_ ( .D(n36), .CK(clk), .RN(rst_n), .Q(rx_data[6]) );
  DFFR_X1 rx_data_reg_5_ ( .D(n35), .CK(clk), .RN(rst_n), .Q(rx_data[5]) );
  DFFR_X1 rx_data_reg_4_ ( .D(n34), .CK(clk), .RN(rst_n), .Q(rx_data[4]) );
  DFFR_X1 rx_data_reg_3_ ( .D(n33), .CK(clk), .RN(rst_n), .Q(rx_data[3]) );
  DFFR_X1 rx_data_reg_2_ ( .D(n32), .CK(clk), .RN(rst_n), .Q(rx_data[2]) );
  DFFR_X1 rx_data_reg_1_ ( .D(n31), .CK(clk), .RN(rst_n), .Q(rx_data[1]) );
  DFFR_X1 rx_data_reg_0_ ( .D(n30), .CK(clk), .RN(rst_n), .Q(rx_data[0]) );
  DFFR_X1 rx_valid_reg ( .D(N11), .CK(clk), .RN(rst_n), .Q(rx_valid) );
  NAND4_X1 U43 ( .A1(rx_link_in[14]), .A2(rx_link_in[13]), .A3(n27), .A4(n28), 
        .ZN(n26) );
  NAND3_X1 U44 ( .A1(rx_link_in[7]), .A2(rx_link_in[5]), .A3(rx_link_in[9]), 
        .ZN(n29) );
  DFFR_X1 state_reg ( .D(n41), .CK(clk), .RN(rst_n), .Q(state), .QN(n2) );
  INV_X1 U3 ( .A(word_err), .ZN(n1) );
  OAI21_X1 U4 ( .B1(word_err), .B2(n26), .A(n14), .ZN(N11) );
  NOR3_X1 U5 ( .A1(n5), .A2(n7), .A3(n6), .ZN(n27) );
  NOR4_X1 U6 ( .A1(n29), .A2(n13), .A3(rx_link_in[8]), .A4(rx_link_in[6]), 
        .ZN(n28) );
  INV_X1 U7 ( .A(rx_link_in[4]), .ZN(n13) );
  INV_X1 U8 ( .A(rx_link_in[12]), .ZN(n5) );
  INV_X1 U9 ( .A(rx_link_in[11]), .ZN(n6) );
  INV_X1 U10 ( .A(rx_link_in[10]), .ZN(n7) );
  NAND2_X1 U11 ( .A1(state), .A2(n1), .ZN(n42) );
  NAND2_X1 U12 ( .A1(state), .A2(n1), .ZN(n14) );
  AOI21_X1 U13 ( .B1(n2), .B2(n26), .A(n1), .ZN(N10) );
  OAI21_X1 U14 ( .B1(n42), .B2(n13), .A(n15), .ZN(n30) );
  NAND2_X1 U15 ( .A1(rx_data[0]), .A2(n42), .ZN(n15) );
  OAI21_X1 U16 ( .B1(n42), .B2(n110), .A(n17), .ZN(n32) );
  INV_X1 U17 ( .A(rx_link_in[6]), .ZN(n110) );
  NAND2_X1 U18 ( .A1(rx_data[2]), .A2(n42), .ZN(n17) );
  OAI21_X1 U19 ( .B1(n42), .B2(n9), .A(n19), .ZN(n34) );
  INV_X1 U20 ( .A(rx_link_in[8]), .ZN(n9) );
  NAND2_X1 U21 ( .A1(rx_data[4]), .A2(n42), .ZN(n19) );
  OAI21_X1 U22 ( .B1(n42), .B2(n7), .A(n21), .ZN(n36) );
  NAND2_X1 U23 ( .A1(rx_data[6]), .A2(n42), .ZN(n21) );
  OAI21_X1 U24 ( .B1(n42), .B2(n5), .A(n23), .ZN(n38) );
  NAND2_X1 U25 ( .A1(rx_data[8]), .A2(n42), .ZN(n23) );
  OAI21_X1 U26 ( .B1(n42), .B2(n3), .A(n25), .ZN(n40) );
  INV_X1 U27 ( .A(rx_link_in[14]), .ZN(n3) );
  NAND2_X1 U28 ( .A1(rx_data[10]), .A2(n42), .ZN(n25) );
  OAI21_X1 U29 ( .B1(n14), .B2(n12), .A(n16), .ZN(n31) );
  INV_X1 U30 ( .A(rx_link_in[5]), .ZN(n12) );
  NAND2_X1 U31 ( .A1(rx_data[1]), .A2(n14), .ZN(n16) );
  OAI21_X1 U32 ( .B1(n14), .B2(n100), .A(n18), .ZN(n33) );
  INV_X1 U33 ( .A(rx_link_in[7]), .ZN(n100) );
  NAND2_X1 U34 ( .A1(rx_data[3]), .A2(n14), .ZN(n18) );
  OAI21_X1 U35 ( .B1(n14), .B2(n8), .A(n20), .ZN(n35) );
  INV_X1 U36 ( .A(rx_link_in[9]), .ZN(n8) );
  NAND2_X1 U37 ( .A1(rx_data[5]), .A2(n14), .ZN(n20) );
  OAI21_X1 U38 ( .B1(n14), .B2(n6), .A(n22), .ZN(n37) );
  NAND2_X1 U39 ( .A1(rx_data[7]), .A2(n14), .ZN(n22) );
  OAI21_X1 U40 ( .B1(n14), .B2(n4), .A(n24), .ZN(n39) );
  INV_X1 U41 ( .A(rx_link_in[13]), .ZN(n4) );
  NAND2_X1 U42 ( .A1(rx_data[9]), .A2(n14), .ZN(n24) );
  NOR3_X1 U45 ( .A1(n26), .A2(word_err), .A3(state), .ZN(n41) );
endmodule


module transceiver ( clk, rst_n, tx_start, tx_data, tx_busy, rx_data, rx_valid, 
        rx_error );
  input [10:0] tx_data;
  output [10:0] rx_data;
  input clk, rst_n, tx_start;
  output tx_busy, rx_valid, rx_error;

  wire   [14:0] link_data;

  tx tx_inst ( .clk(clk), .rst_n(rst_n), .tx_start(tx_start), .tx_data(tx_data), .tx_busy(tx_busy), .tx_link_out(link_data) );
  rx rx_inst ( .clk(clk), .rst_n(rst_n), .rx_link_in(link_data), .rx_data(
        rx_data), .rx_valid(rx_valid), .rx_error(rx_error) );
endmodule

