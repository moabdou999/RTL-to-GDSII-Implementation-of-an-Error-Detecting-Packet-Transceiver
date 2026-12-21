
module tx ( clk, rst_n, tx_start, tx_data, tx_busy, tx_link_out );
  input [10:0] tx_data;
  output [14:0] tx_link_out;
  input clk, rst_n, tx_start;
  output tx_busy;
  wire   n48, n49, n50, n51, n52, n53, n54, n55, n56, n57, n58, n6, n1, n2, n3,
         n4, n5, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18, n19,
         n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30, n31, n32, n33,
         n34, n35, n36, n37, n38, n39, n40, n41, n42, n43, n44, n45, n46, n47,
         n59, n60, n61, n62, n64, n65, n68, n69;

  DFFR_X1 current_state_reg_0_ ( .D(n2), .CK(clk), .RN(rst_n), .QN(n6) );
  XOR2_X1 U60 ( .A(n28), .B(n29), .Z(n27) );
  XOR2_X1 U61 ( .A(n33), .B(n34), .Z(n32) );
  XOR2_X1 U62 ( .A(n29), .B(n35), .Z(n34) );
  XOR2_X1 U63 ( .A(n68), .B(n60), .Z(n29) );
  XOR2_X1 U64 ( .A(n4), .B(n36), .Z(n33) );
  XOR2_X1 U65 ( .A(n47), .B(n62), .Z(n36) );
  XOR2_X1 U66 ( .A(n38), .B(n39), .Z(n37) );
  XOR2_X1 U67 ( .A(n30), .B(n40), .Z(n39) );
  XOR2_X1 U68 ( .A(n8), .B(n10), .Z(n30) );
  XOR2_X1 U69 ( .A(n4), .B(n41), .Z(n38) );
  XOR2_X1 U70 ( .A(n59), .B(n61), .Z(n41) );
  XOR2_X1 U71 ( .A(n43), .B(n44), .Z(n42) );
  XOR2_X1 U72 ( .A(n60), .B(n61), .Z(n44) );
  XOR2_X1 U73 ( .A(n64), .B(n40), .Z(n31) );
  XOR2_X1 U74 ( .A(n65), .B(n47), .Z(n40) );
  DFFR_X1 current_state_reg_1_ ( .D(n69), .CK(clk), .RN(rst_n), .Q(n46) );
  DFFR_X1 data_reg_reg_10_ ( .D(n48), .CK(clk), .RN(rst_n), .Q(n68), .QN(n3)
         );
  DFFR_X1 data_reg_reg_9_ ( .D(n49), .CK(clk), .RN(rst_n), .QN(n4) );
  DFFR_X1 data_reg_reg_8_ ( .D(n50), .CK(clk), .RN(rst_n), .Q(n61), .QN(n5) );
  DFFR_X1 data_reg_reg_7_ ( .D(n51), .CK(clk), .RN(rst_n), .Q(n60), .QN(n7) );
  DFFR_X1 data_reg_reg_6_ ( .D(n52), .CK(clk), .RN(rst_n), .QN(n8) );
  DFFR_X1 data_reg_reg_5_ ( .D(n53), .CK(clk), .RN(rst_n), .QN(n9) );
  DFFR_X1 data_reg_reg_4_ ( .D(n54), .CK(clk), .RN(rst_n), .Q(n62), .QN(n10)
         );
  DFFR_X1 data_reg_reg_3_ ( .D(n55), .CK(clk), .RN(rst_n), .Q(n59), .QN(n11)
         );
  DFFR_X1 data_reg_reg_2_ ( .D(n56), .CK(clk), .RN(rst_n), .Q(n47), .QN(n12)
         );
  DFFR_X1 data_reg_reg_1_ ( .D(n57), .CK(clk), .RN(rst_n), .Q(n65), .QN(n13)
         );
  DFFR_X1 data_reg_reg_0_ ( .D(n58), .CK(clk), .RN(rst_n), .Q(n64), .QN(n14)
         );
  INV_X1 U3 ( .A(n69), .ZN(n1) );
  OAI21_X1 U4 ( .B1(n26), .B2(n5), .A(n1), .ZN(tx_link_out[12]) );
  OAI21_X1 U5 ( .B1(n26), .B2(n7), .A(n1), .ZN(tx_link_out[11]) );
  OAI21_X1 U6 ( .B1(n26), .B2(n11), .A(n1), .ZN(tx_link_out[7]) );
  OAI21_X1 U7 ( .B1(n26), .B2(n3), .A(n1), .ZN(tx_link_out[14]) );
  NOR2_X1 U8 ( .A1(n26), .A2(n12), .ZN(tx_link_out[6]) );
  NOR2_X1 U9 ( .A1(n26), .A2(n10), .ZN(tx_link_out[8]) );
  OAI21_X1 U10 ( .B1(n37), .B2(n26), .A(n1), .ZN(tx_link_out[1]) );
  OAI21_X1 U11 ( .B1(n26), .B2(n4), .A(n1), .ZN(tx_link_out[13]) );
  OAI21_X1 U12 ( .B1(n26), .B2(n9), .A(n1), .ZN(tx_link_out[9]) );
  OAI21_X1 U13 ( .B1(n26), .B2(n14), .A(n1), .ZN(tx_link_out[4]) );
  XNOR2_X1 U14 ( .A(n30), .B(n31), .ZN(n28) );
  OAI21_X1 U15 ( .B1(n26), .B2(n13), .A(n1), .ZN(tx_link_out[5]) );
  OAI21_X1 U16 ( .B1(n26), .B2(n8), .A(n1), .ZN(tx_link_out[10]) );
  OAI21_X1 U17 ( .B1(n32), .B2(n26), .A(n1), .ZN(tx_link_out[2]) );
  XNOR2_X1 U18 ( .A(n35), .B(n31), .ZN(n43) );
  OAI21_X1 U19 ( .B1(n27), .B2(n26), .A(n1), .ZN(tx_link_out[3]) );
  INV_X1 U20 ( .A(n45), .ZN(n2) );
  NAND2_X1 U21 ( .A1(n1), .A2(n26), .ZN(tx_busy) );
  NAND2_X1 U22 ( .A1(n46), .A2(n6), .ZN(n26) );
  XNOR2_X1 U23 ( .A(n9), .B(n59), .ZN(n35) );
  NOR2_X1 U24 ( .A1(n42), .A2(n26), .ZN(tx_link_out[0]) );
  NOR2_X1 U25 ( .A1(n46), .A2(n6), .ZN(n69) );
  NAND2_X1 U26 ( .A1(tx_start), .A2(n6), .ZN(n45) );
  OAI22_X1 U27 ( .A1(n45), .A2(n25), .B1(n2), .B2(n14), .ZN(n58) );
  INV_X1 U28 ( .A(tx_data[0]), .ZN(n25) );
  OAI22_X1 U29 ( .A1(n45), .A2(n24), .B1(n2), .B2(n13), .ZN(n57) );
  INV_X1 U30 ( .A(tx_data[1]), .ZN(n24) );
  OAI22_X1 U31 ( .A1(n45), .A2(n23), .B1(n2), .B2(n12), .ZN(n56) );
  INV_X1 U32 ( .A(tx_data[2]), .ZN(n23) );
  OAI22_X1 U33 ( .A1(n45), .A2(n22), .B1(n2), .B2(n11), .ZN(n55) );
  INV_X1 U34 ( .A(tx_data[3]), .ZN(n22) );
  OAI22_X1 U35 ( .A1(n45), .A2(n21), .B1(n2), .B2(n10), .ZN(n54) );
  INV_X1 U36 ( .A(tx_data[4]), .ZN(n21) );
  OAI22_X1 U37 ( .A1(n45), .A2(n20), .B1(n2), .B2(n9), .ZN(n53) );
  INV_X1 U38 ( .A(tx_data[5]), .ZN(n20) );
  OAI22_X1 U39 ( .A1(n45), .A2(n19), .B1(n2), .B2(n8), .ZN(n52) );
  INV_X1 U40 ( .A(tx_data[6]), .ZN(n19) );
  OAI22_X1 U41 ( .A1(n45), .A2(n18), .B1(n2), .B2(n7), .ZN(n51) );
  INV_X1 U42 ( .A(tx_data[7]), .ZN(n18) );
  OAI22_X1 U43 ( .A1(n45), .A2(n17), .B1(n2), .B2(n5), .ZN(n50) );
  INV_X1 U44 ( .A(tx_data[8]), .ZN(n17) );
  OAI22_X1 U45 ( .A1(n45), .A2(n16), .B1(n2), .B2(n4), .ZN(n49) );
  INV_X1 U46 ( .A(tx_data[9]), .ZN(n16) );
  OAI22_X1 U47 ( .A1(n45), .A2(n15), .B1(n2), .B2(n3), .ZN(n48) );
  INV_X1 U48 ( .A(tx_data[10]), .ZN(n15) );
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
  XNOR2_X1 U1 ( .A(rx_word[12]), .B(n15), .ZN(n14) );
  XNOR2_X1 U2 ( .A(n18), .B(n15), .ZN(n3) );
  XNOR2_X1 U3 ( .A(rx_word[11]), .B(rx_word[4]), .ZN(n18) );
  XNOR2_X1 U4 ( .A(rx_word[14]), .B(rx_word[2]), .ZN(n9) );
  OR4_X1 U5 ( .A1(syndrome[0]), .A2(syndrome[1]), .A3(syndrome[2]), .A4(
        syndrome[3]), .ZN(word_err) );
  XNOR2_X1 U6 ( .A(n5), .B(n6), .ZN(syndrome[2]) );
  XNOR2_X1 U7 ( .A(n16), .B(n17), .ZN(syndrome[0]) );
  XNOR2_X1 U8 ( .A(n11), .B(n12), .ZN(syndrome[1]) );
  XNOR2_X1 U9 ( .A(n1), .B(n2), .ZN(syndrome[3]) );
  XNOR2_X1 U10 ( .A(rx_word[14]), .B(rx_word[3]), .ZN(n1) );
  XNOR2_X1 U11 ( .A(rx_word[12]), .B(rx_word[0]), .ZN(n16) );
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
  NAND3_X1 U35 ( .A1(rx_link_in[12]), .A2(rx_link_in[11]), .A3(rx_link_in[13]), 
        .ZN(n19) );
  DFFR_X1 state_reg ( .D(n41), .CK(clk), .RN(rst_n), .Q(state), .QN(n3) );
  DFFR_X1 rx_error_reg ( .D(N10), .CK(clk), .RN(rst_n), .Q(rx_error) );
  DFFR_X1 rx_valid_reg ( .D(N11), .CK(clk), .RN(rst_n), .Q(rx_valid) );
  INV_X1 U3 ( .A(word_err), .ZN(n2) );
  NAND4_X1 U4 ( .A1(rx_link_in[9]), .A2(rx_link_in[7]), .A3(n17), .A4(n18), 
        .ZN(n15) );
  NOR3_X1 U5 ( .A1(n13), .A2(n4), .A3(n14), .ZN(n17) );
  NOR4_X1 U6 ( .A1(n19), .A2(n8), .A3(rx_link_in[8]), .A4(rx_link_in[6]), .ZN(
        n18) );
  INV_X1 U7 ( .A(rx_link_in[14]), .ZN(n4) );
  INV_X1 U8 ( .A(rx_link_in[4]), .ZN(n14) );
  INV_X1 U9 ( .A(rx_link_in[10]), .ZN(n8) );
  INV_X1 U10 ( .A(rx_link_in[5]), .ZN(n13) );
  INV_X1 U11 ( .A(n16), .ZN(n1) );
  OAI21_X1 U12 ( .B1(word_err), .B2(n15), .A(n16), .ZN(N11) );
  NAND2_X1 U13 ( .A1(state), .A2(n2), .ZN(n16) );
  OAI22_X1 U14 ( .A1(n1), .A2(n21), .B1(n16), .B2(n12), .ZN(n32) );
  INV_X1 U15 ( .A(rx_link_in[6]), .ZN(n12) );
  OAI22_X1 U16 ( .A1(n1), .A2(n22), .B1(n16), .B2(n100), .ZN(n34) );
  INV_X1 U17 ( .A(rx_link_in[8]), .ZN(n100) );
  OAI22_X1 U18 ( .A1(n1), .A2(n20), .B1(n14), .B2(n16), .ZN(n30) );
  OAI22_X1 U19 ( .A1(n1), .A2(n26), .B1(n13), .B2(n16), .ZN(n31) );
  OAI22_X1 U20 ( .A1(n1), .A2(n27), .B1(n110), .B2(n16), .ZN(n33) );
  INV_X1 U21 ( .A(rx_link_in[7]), .ZN(n110) );
  OAI22_X1 U22 ( .A1(n1), .A2(n28), .B1(n9), .B2(n16), .ZN(n35) );
  INV_X1 U23 ( .A(rx_link_in[9]), .ZN(n9) );
  OAI22_X1 U24 ( .A1(n1), .A2(n23), .B1(n8), .B2(n16), .ZN(n36) );
  OAI22_X1 U25 ( .A1(n1), .A2(n29), .B1(n7), .B2(n16), .ZN(n37) );
  INV_X1 U26 ( .A(rx_link_in[11]), .ZN(n7) );
  OAI22_X1 U27 ( .A1(n1), .A2(n24), .B1(n6), .B2(n16), .ZN(n38) );
  INV_X1 U28 ( .A(rx_link_in[12]), .ZN(n6) );
  OAI22_X1 U29 ( .A1(n1), .A2(n42), .B1(n5), .B2(n16), .ZN(n39) );
  INV_X1 U30 ( .A(rx_link_in[13]), .ZN(n5) );
  OAI22_X1 U31 ( .A1(n1), .A2(n25), .B1(n4), .B2(n16), .ZN(n40) );
  NOR3_X1 U32 ( .A1(n15), .A2(word_err), .A3(state), .ZN(n41) );
  AOI21_X1 U33 ( .B1(n3), .B2(n15), .A(n2), .ZN(N10) );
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

