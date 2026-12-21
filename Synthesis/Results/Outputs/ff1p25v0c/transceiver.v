
module tx ( clk, rst_n, tx_start, tx_data, tx_busy, tx_link_out );
  input [10:0] tx_data;
  output [14:0] tx_link_out;
  input clk, rst_n, tx_start;
  output tx_busy;
  wire   n48, n49, n50, n51, n52, n53, n54, n55, n56, n57, n58, n7, n47, n59,
         n61, n62, n1, n2, n3, n4, n5, n6, n8, n9, n10, n11, n12, n13, n14,
         n15, n16, n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28,
         n29, n30, n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42,
         n43, n44, n45, n46, n67, n60, n63;

  DFFR_X1 current_state_reg_1_ ( .D(n1), .CK(clk), .RN(rst_n), .QN(n45) );
  DFFR_X1 data_reg_reg_7_ ( .D(n51), .CK(clk), .RN(rst_n), .QN(n7) );
  XOR2_X1 U53 ( .A(n17), .B(n18), .Z(n16) );
  XOR2_X1 U54 ( .A(n19), .B(n20), .Z(n18) );
  XOR2_X1 U55 ( .A(n22), .B(n23), .Z(n21) );
  XOR2_X1 U56 ( .A(n17), .B(n24), .Z(n23) );
  XOR2_X1 U57 ( .A(n27), .B(n28), .Z(n26) );
  XOR2_X1 U58 ( .A(n29), .B(n20), .Z(n28) );
  XOR2_X1 U59 ( .A(n32), .B(n33), .Z(n31) );
  XOR2_X1 U60 ( .A(n19), .B(n24), .Z(n33) );
  NAND2_X1 U61 ( .A1(n15), .A2(n14), .ZN(tx_busy) );
  NAND2_X1 U63 ( .A1(tx_data[0]), .A2(n60), .ZN(n34) );
  NAND2_X1 U64 ( .A1(tx_data[1]), .A2(n60), .ZN(n35) );
  NAND2_X1 U65 ( .A1(tx_data[2]), .A2(n60), .ZN(n36) );
  NAND2_X1 U66 ( .A1(tx_data[3]), .A2(n63), .ZN(n37) );
  NAND2_X1 U67 ( .A1(tx_data[4]), .A2(n63), .ZN(n38) );
  NAND2_X1 U68 ( .A1(tx_data[5]), .A2(n63), .ZN(n39) );
  NAND2_X1 U69 ( .A1(tx_data[6]), .A2(n63), .ZN(n40) );
  NAND2_X1 U70 ( .A1(tx_data[7]), .A2(n67), .ZN(n41) );
  NAND2_X1 U71 ( .A1(tx_data[8]), .A2(n67), .ZN(n42) );
  NAND2_X1 U72 ( .A1(tx_data[9]), .A2(n67), .ZN(n43) );
  NAND2_X1 U73 ( .A1(tx_data[10]), .A2(n67), .ZN(n44) );
  DFFR_X1 current_state_reg_0_ ( .D(n60), .CK(clk), .RN(rst_n), .Q(n46) );
  DFFR_X1 data_reg_reg_9_ ( .D(n49), .CK(clk), .RN(rst_n), .QN(n3) );
  DFFR_X1 data_reg_reg_0_ ( .D(n58), .CK(clk), .RN(rst_n), .QN(n12) );
  DFFR_X1 data_reg_reg_10_ ( .D(n48), .CK(clk), .RN(rst_n), .QN(n2) );
  DFFR_X1 data_reg_reg_6_ ( .D(n52), .CK(clk), .RN(rst_n), .QN(n5) );
  DFFR_X1 data_reg_reg_5_ ( .D(n53), .CK(clk), .RN(rst_n), .QN(n6) );
  DFFR_X1 data_reg_reg_4_ ( .D(n54), .CK(clk), .RN(rst_n), .Q(n62), .QN(n8) );
  DFFR_X1 data_reg_reg_3_ ( .D(n55), .CK(clk), .RN(rst_n), .Q(n59), .QN(n9) );
  DFFR_X1 data_reg_reg_1_ ( .D(n57), .CK(clk), .RN(rst_n), .QN(n11) );
  DFFR_X1 data_reg_reg_2_ ( .D(n56), .CK(clk), .RN(rst_n), .Q(n47), .QN(n10)
         );
  DFFR_X1 data_reg_reg_8_ ( .D(n50), .CK(clk), .RN(rst_n), .Q(n61), .QN(n4) );
  OAI21_X1 U3 ( .B1(n14), .B2(n4), .A(n15), .ZN(tx_link_out[12]) );
  NOR2_X1 U4 ( .A1(n14), .A2(n8), .ZN(tx_link_out[8]) );
  OAI21_X1 U5 ( .B1(n14), .B2(n3), .A(n15), .ZN(tx_link_out[13]) );
  OAI21_X1 U6 ( .B1(n14), .B2(n9), .A(n15), .ZN(tx_link_out[7]) );
  NOR2_X1 U7 ( .A1(n14), .A2(n10), .ZN(tx_link_out[6]) );
  OAI21_X1 U8 ( .B1(n26), .B2(n14), .A(n15), .ZN(tx_link_out[1]) );
  OAI21_X1 U9 ( .B1(n14), .B2(n2), .A(n15), .ZN(tx_link_out[14]) );
  OAI21_X1 U10 ( .B1(n14), .B2(n6), .A(n15), .ZN(tx_link_out[9]) );
  OAI21_X1 U11 ( .B1(n14), .B2(n12), .A(n15), .ZN(tx_link_out[4]) );
  OAI21_X1 U12 ( .B1(n14), .B2(n5), .A(n15), .ZN(tx_link_out[10]) );
  OAI21_X1 U13 ( .B1(n14), .B2(n21), .A(n15), .ZN(tx_link_out[2]) );
  OAI21_X1 U14 ( .B1(n14), .B2(n11), .A(n15), .ZN(tx_link_out[5]) );
  XNOR2_X1 U15 ( .A(n12), .B(n29), .ZN(n19) );
  OAI21_X1 U16 ( .B1(n14), .B2(n16), .A(n15), .ZN(tx_link_out[3]) );
  INV_X1 U17 ( .A(n15), .ZN(n1) );
  NAND2_X1 U18 ( .A1(n45), .A2(n46), .ZN(n15) );
  OAI21_X1 U19 ( .B1(n7), .B2(n14), .A(n15), .ZN(tx_link_out[11]) );
  OR2_X1 U20 ( .A1(n45), .A2(n46), .ZN(n14) );
  NOR2_X1 U21 ( .A1(n14), .A2(n31), .ZN(tx_link_out[0]) );
  XNOR2_X1 U22 ( .A(n7), .B(n4), .ZN(n32) );
  XNOR2_X1 U23 ( .A(n10), .B(n25), .ZN(n22) );
  XNOR2_X1 U24 ( .A(n3), .B(n62), .ZN(n25) );
  XNOR2_X1 U25 ( .A(n11), .B(n47), .ZN(n29) );
  XNOR2_X1 U26 ( .A(n2), .B(n7), .ZN(n17) );
  XNOR2_X1 U27 ( .A(n5), .B(n62), .ZN(n20) );
  XNOR2_X1 U28 ( .A(n6), .B(n59), .ZN(n24) );
  XNOR2_X1 U29 ( .A(n59), .B(n30), .ZN(n27) );
  XNOR2_X1 U30 ( .A(n3), .B(n61), .ZN(n30) );
  NOR2_X1 U31 ( .A1(n13), .A2(n46), .ZN(n60) );
  NOR2_X1 U32 ( .A1(n13), .A2(n46), .ZN(n63) );
  NOR2_X1 U33 ( .A1(n13), .A2(n46), .ZN(n67) );
  OAI21_X1 U34 ( .B1(n7), .B2(n60), .A(n41), .ZN(n51) );
  OAI21_X1 U35 ( .B1(n67), .B2(n12), .A(n34), .ZN(n58) );
  OAI21_X1 U36 ( .B1(n67), .B2(n11), .A(n35), .ZN(n57) );
  OAI21_X1 U37 ( .B1(n67), .B2(n10), .A(n36), .ZN(n56) );
  OAI21_X1 U38 ( .B1(n63), .B2(n9), .A(n37), .ZN(n55) );
  OAI21_X1 U39 ( .B1(n63), .B2(n8), .A(n38), .ZN(n54) );
  OAI21_X1 U40 ( .B1(n63), .B2(n6), .A(n39), .ZN(n53) );
  OAI21_X1 U41 ( .B1(n63), .B2(n5), .A(n40), .ZN(n52) );
  OAI21_X1 U42 ( .B1(n60), .B2(n4), .A(n42), .ZN(n50) );
  OAI21_X1 U43 ( .B1(n60), .B2(n3), .A(n43), .ZN(n49) );
  OAI21_X1 U44 ( .B1(n67), .B2(n2), .A(n44), .ZN(n48) );
  INV_X1 U45 ( .A(tx_start), .ZN(n13) );
endmodule


module rx_parity_checker ( rx_word, syndrome, word_err );
  input [14:0] rx_word;
  output [3:0] syndrome;
  output word_err;
  wire   n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n16, n17,
         n18, n19, n1;

  XOR2_X1 U13 ( .A(rx_word[3]), .B(rx_word[14]), .Z(n3) );
  XOR2_X1 U14 ( .A(n4), .B(n5), .Z(n2) );
  XOR2_X1 U15 ( .A(n8), .B(n9), .Z(n7) );
  XOR2_X1 U16 ( .A(rx_word[13]), .B(rx_word[11]), .Z(n9) );
  XOR2_X1 U17 ( .A(n10), .B(n11), .Z(n6) );
  XOR2_X1 U18 ( .A(rx_word[8]), .B(rx_word[6]), .Z(n11) );
  XOR2_X1 U19 ( .A(rx_word[13]), .B(n14), .Z(n13) );
  XOR2_X1 U20 ( .A(rx_word[7]), .B(rx_word[1]), .Z(n14) );
  XOR2_X1 U22 ( .A(rx_word[12]), .B(rx_word[0]), .Z(n18) );
  XOR2_X1 U23 ( .A(rx_word[6]), .B(rx_word[5]), .Z(n16) );
  XOR2_X1 U24 ( .A(rx_word[7]), .B(rx_word[9]), .Z(n8) );
  XOR2_X1 U1 ( .A(n1), .B(n4), .Z(n12) );
  XOR2_X1 U2 ( .A(rx_word[12]), .B(n16), .Z(n1) );
  XNOR2_X1 U3 ( .A(rx_word[8]), .B(rx_word[10]), .ZN(n4) );
  XNOR2_X1 U4 ( .A(n8), .B(n5), .ZN(n17) );
  XNOR2_X1 U5 ( .A(rx_word[14]), .B(rx_word[2]), .ZN(n10) );
  XNOR2_X1 U6 ( .A(n19), .B(n16), .ZN(n5) );
  XNOR2_X1 U7 ( .A(rx_word[11]), .B(rx_word[4]), .ZN(n19) );
  OR4_X1 U8 ( .A1(syndrome[0]), .A2(syndrome[1]), .A3(syndrome[2]), .A4(
        syndrome[3]), .ZN(word_err) );
  XNOR2_X1 U9 ( .A(n12), .B(n13), .ZN(syndrome[1]) );
  XNOR2_X1 U10 ( .A(n6), .B(n7), .ZN(syndrome[2]) );
  XNOR2_X1 U11 ( .A(n17), .B(n18), .ZN(syndrome[0]) );
  XNOR2_X1 U12 ( .A(n2), .B(n3), .ZN(syndrome[3]) );
endmodule


module rx ( clk, rst_n, rx_link_in, rx_data, rx_valid, rx_error );
  input [14:0] rx_link_in;
  output [10:0] rx_data;
  input clk, rst_n;
  output rx_valid, rx_error;
  wire   word_err, state, N10, N11, n30, n31, n32, n33, n34, n35, n36, n37,
         n38, n39, n40, n41, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29,
         n42, n1, n2, n3, n4, n5, n6, n7, n8, n9, n100, n110, n12, n13, n14,
         n15, n16, n17, n18, n19, SYNOPSYS_UNCONNECTED_1,
         SYNOPSYS_UNCONNECTED_2, SYNOPSYS_UNCONNECTED_3,
         SYNOPSYS_UNCONNECTED_4;

  rx_parity_checker parity_checker ( .rx_word(rx_link_in), .syndrome({
        SYNOPSYS_UNCONNECTED_1, SYNOPSYS_UNCONNECTED_2, SYNOPSYS_UNCONNECTED_3, 
        SYNOPSYS_UNCONNECTED_4}), .word_err(word_err) );
  DFFR_X1 rx_data_reg_10_ ( .D(n40), .CK(clk), .RN(rst_n), .Q(rx_data[10]), 
        .QN(n25) );
  DFFR_X1 rx_data_reg_9_ ( .D(n39), .CK(clk), .RN(rst_n), .Q(rx_data[9]), .QN(
        n42) );
  DFFR_X1 rx_data_reg_8_ ( .D(n38), .CK(clk), .RN(rst_n), .Q(rx_data[8]), .QN(
        n24) );
  DFFR_X1 rx_data_reg_7_ ( .D(n37), .CK(clk), .RN(rst_n), .Q(rx_data[7]), .QN(
        n29) );
  DFFR_X1 rx_data_reg_6_ ( .D(n36), .CK(clk), .RN(rst_n), .Q(rx_data[6]), .QN(
        n23) );
  DFFR_X1 rx_data_reg_5_ ( .D(n35), .CK(clk), .RN(rst_n), .Q(rx_data[5]), .QN(
        n28) );
  DFFR_X1 rx_data_reg_4_ ( .D(n34), .CK(clk), .RN(rst_n), .Q(rx_data[4]), .QN(
        n22) );
  DFFR_X1 rx_data_reg_3_ ( .D(n33), .CK(clk), .RN(rst_n), .Q(rx_data[3]), .QN(
        n27) );
  DFFR_X1 rx_data_reg_2_ ( .D(n32), .CK(clk), .RN(rst_n), .Q(rx_data[2]), .QN(
        n21) );
  DFFR_X1 rx_data_reg_1_ ( .D(n31), .CK(clk), .RN(rst_n), .Q(rx_data[1]), .QN(
        n26) );
  DFFR_X1 rx_data_reg_0_ ( .D(n30), .CK(clk), .RN(rst_n), .Q(rx_data[0]), .QN(
        n20) );
  DFFR_X1 state_reg ( .D(n41), .CK(clk), .RN(rst_n), .Q(state), .QN(n3) );
  DFFR_X1 rx_error_reg ( .D(N10), .CK(clk), .RN(rst_n), .Q(rx_error) );
  DFFR_X1 rx_valid_reg ( .D(N11), .CK(clk), .RN(rst_n), .Q(rx_valid) );
  INV_X1 U3 ( .A(word_err), .ZN(n2) );
  INV_X1 U4 ( .A(rx_link_in[14]), .ZN(n4) );
  INV_X1 U5 ( .A(rx_link_in[10]), .ZN(n8) );
  INV_X1 U6 ( .A(rx_link_in[4]), .ZN(n14) );
  INV_X1 U7 ( .A(rx_link_in[5]), .ZN(n13) );
  INV_X1 U8 ( .A(n16), .ZN(n1) );
  OAI21_X1 U9 ( .B1(word_err), .B2(n15), .A(n16), .ZN(N11) );
  NAND4_X1 U10 ( .A1(rx_link_in[9]), .A2(rx_link_in[7]), .A3(n17), .A4(n18), 
        .ZN(n15) );
  NOR3_X1 U11 ( .A1(n13), .A2(n4), .A3(n14), .ZN(n17) );
  NOR4_X1 U12 ( .A1(n19), .A2(n8), .A3(rx_link_in[8]), .A4(rx_link_in[6]), 
        .ZN(n18) );
  NAND3_X1 U13 ( .A1(rx_link_in[12]), .A2(rx_link_in[11]), .A3(rx_link_in[13]), 
        .ZN(n19) );
  NAND2_X1 U14 ( .A1(state), .A2(n2), .ZN(n16) );
  OAI22_X1 U15 ( .A1(n1), .A2(n21), .B1(n16), .B2(n12), .ZN(n32) );
  INV_X1 U16 ( .A(rx_link_in[6]), .ZN(n12) );
  OAI22_X1 U17 ( .A1(n1), .A2(n22), .B1(n16), .B2(n100), .ZN(n34) );
  INV_X1 U18 ( .A(rx_link_in[8]), .ZN(n100) );
  OAI22_X1 U19 ( .A1(n1), .A2(n20), .B1(n14), .B2(n16), .ZN(n30) );
  OAI22_X1 U20 ( .A1(n1), .A2(n26), .B1(n13), .B2(n16), .ZN(n31) );
  OAI22_X1 U21 ( .A1(n1), .A2(n27), .B1(n110), .B2(n16), .ZN(n33) );
  INV_X1 U22 ( .A(rx_link_in[7]), .ZN(n110) );
  OAI22_X1 U23 ( .A1(n1), .A2(n28), .B1(n9), .B2(n16), .ZN(n35) );
  INV_X1 U24 ( .A(rx_link_in[9]), .ZN(n9) );
  OAI22_X1 U25 ( .A1(n1), .A2(n23), .B1(n8), .B2(n16), .ZN(n36) );
  OAI22_X1 U26 ( .A1(n1), .A2(n29), .B1(n7), .B2(n16), .ZN(n37) );
  INV_X1 U27 ( .A(rx_link_in[11]), .ZN(n7) );
  OAI22_X1 U28 ( .A1(n1), .A2(n24), .B1(n6), .B2(n16), .ZN(n38) );
  INV_X1 U29 ( .A(rx_link_in[12]), .ZN(n6) );
  OAI22_X1 U30 ( .A1(n1), .A2(n42), .B1(n5), .B2(n16), .ZN(n39) );
  INV_X1 U31 ( .A(rx_link_in[13]), .ZN(n5) );
  OAI22_X1 U32 ( .A1(n1), .A2(n25), .B1(n4), .B2(n16), .ZN(n40) );
  NOR3_X1 U33 ( .A1(n15), .A2(word_err), .A3(state), .ZN(n41) );
  AOI21_X1 U34 ( .B1(n3), .B2(n15), .A(n2), .ZN(N10) );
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

