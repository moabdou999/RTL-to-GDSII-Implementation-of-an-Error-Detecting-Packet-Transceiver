// IC Compiler II Verilog Writer
// Generated on 12/23/2026 at 11:23:19
// Library Name: transceiver_sweep.nlib
// Block Name: transceiver_u070
// User Label: 
// Write Command: write_verilog -include { pg_netlist } /mnt/hgfs/shared_folder/work/Pnr/output/transceiver_u070/transceiver_icc.v
module rx_parity_checker ( rx_word , syndrome , word_err , VDD , VSS ) ;
input  [14:0] rx_word ;
output [3:0] syndrome ;
output word_err ;
input  VDD ;
input  VSS ;

XOR2_X1 U12 ( .A ( n3 ) , .B ( n4 ) , .Z ( n2 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
XOR2_X1 U13 ( .A ( n7 ) , .B ( n8 ) , .Z ( n6 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
XOR2_X1 U14 ( .A ( rx_word[13] ) , .B ( rx_word[11] ) , .Z ( n8 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2_X1 U15 ( .A ( n9 ) , .B ( n10 ) , .Z ( n5 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
XOR2_X1 U16 ( .A ( rx_word[8] ) , .B ( rx_word[6] ) , .Z ( n10 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2_X1 U17 ( .A ( rx_word[13] ) , .B ( n13 ) , .Z ( n12 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
XOR2_X1 U18 ( .A ( rx_word[7] ) , .B ( rx_word[1] ) , .Z ( n13 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2_X1 U19 ( .A ( n14 ) , .B ( n4 ) , .Z ( n11 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
XOR2_X1 U20 ( .A ( rx_word[8] ) , .B ( rx_word[10] ) , .Z ( n4 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2_X1 U21 ( .A ( n3 ) , .B ( n7 ) , .Z ( n17 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
XOR2_X1 U22 ( .A ( rx_word[7] ) , .B ( rx_word[9] ) , .Z ( n7 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2_X1 U23 ( .A ( rx_word[6] ) , .B ( rx_word[5] ) , .Z ( n15 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
XNOR2_X1 U1 ( .A ( rx_word[14] ) , .B ( rx_word[2] ) , .ZN ( n9 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
XNOR2_X1 U2 ( .A ( rx_word[12] ) , .B ( n15 ) , .ZN ( n14 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
XNOR2_X1 U3 ( .A ( n18 ) , .B ( n15 ) , .ZN ( n3 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
XNOR2_X1 U4 ( .A ( rx_word[11] ) , .B ( rx_word[4] ) , .ZN ( n18 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
XNOR2_X1 U5 ( .A ( n1 ) , .B ( n2 ) , .ZN ( N_gOb0_syndrome_3_ ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
XNOR2_X1 U6 ( .A ( rx_word[14] ) , .B ( rx_word[3] ) , .ZN ( n1 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
OR4_X1 U7 ( .A1 ( N_gOb3_syndrome_0_ ) , .A2 ( N_gOb2_syndrome_1_ ) , 
    .A3 ( N_gOb1_syndrome_2_ ) , .A4 ( N_gOb0_syndrome_3_ ) , 
    .ZN ( word_err ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XNOR2_X1 U8 ( .A ( n5 ) , .B ( n6 ) , .ZN ( N_gOb1_syndrome_2_ ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
XNOR2_X1 U9 ( .A ( n16 ) , .B ( n17 ) , .ZN ( N_gOb3_syndrome_0_ ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
XNOR2_X1 U10 ( .A ( n11 ) , .B ( n12 ) , .ZN ( N_gOb2_syndrome_1_ ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
XNOR2_X1 U11 ( .A ( rx_word[12] ) , .B ( rx_word[0] ) , .ZN ( n16 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
endmodule


module rx ( clk , rst_n , rx_link_in , rx_data , rx_valid , rx_error , VDD , 
    VSS ) ;
input  clk ;
input  rst_n ;
input  [14:0] rx_link_in ;
output [10:0] rx_data ;
output rx_valid ;
output rx_error ;
input  VDD ;
input  VSS ;

rx_parity_checker parity_checker ( .rx_word ( rx_link_in ) , 
    .word_err ( word_err ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFR_X1 rx_data_reg_10_ ( .D ( n31 ) , .CK ( clk ) , .RN ( rst_n ) , 
    .Q ( rx_data[10] ) , .QN ( n30 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFR_X1 rx_data_reg_9_ ( .D ( n33 ) , .CK ( clk ) , .RN ( rst_n ) , 
    .Q ( rx_data[9] ) , .QN ( n29 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFR_X1 rx_data_reg_8_ ( .D ( n34 ) , .CK ( clk ) , .RN ( rst_n ) , 
    .Q ( rx_data[8] ) , .QN ( n28 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFR_X1 rx_data_reg_7_ ( .D ( n35 ) , .CK ( clk ) , .RN ( rst_n ) , 
    .Q ( rx_data[7] ) , .QN ( n27 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFR_X1 rx_data_reg_6_ ( .D ( n36 ) , .CK ( clk ) , .RN ( rst_n ) , 
    .Q ( rx_data[6] ) , .QN ( n26 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFR_X1 rx_data_reg_5_ ( .D ( n37 ) , .CK ( clk ) , .RN ( rst_n ) , 
    .Q ( rx_data[5] ) , .QN ( n25 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFR_X1 rx_data_reg_4_ ( .D ( n38 ) , .CK ( clk ) , .RN ( rst_n ) , 
    .Q ( rx_data[4] ) , .QN ( n24 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFR_X1 rx_data_reg_3_ ( .D ( n39 ) , .CK ( clk ) , .RN ( rst_n ) , 
    .Q ( rx_data[3] ) , .QN ( n23 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFR_X1 rx_data_reg_2_ ( .D ( n40 ) , .CK ( clk ) , .RN ( rst_n ) , 
    .Q ( rx_data[2] ) , .QN ( n22 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFR_X1 rx_data_reg_1_ ( .D ( n41 ) , .CK ( clk ) , .RN ( rst_n ) , 
    .Q ( rx_data[1] ) , .QN ( n21 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFR_X1 rx_data_reg_0_ ( .D ( n42 ) , .CK ( clk ) , .RN ( rst_n ) , 
    .Q ( rx_data[0] ) , .QN ( n20 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND4_X1 U34 ( .A1 ( rx_link_in[4] ) , .A2 ( rx_link_in[5] ) , .A3 ( n17 ) , 
    .A4 ( n18 ) , .ZN ( n16 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND3_X1 U35 ( .A1 ( rx_link_in[12] ) , .A2 ( rx_link_in[13] ) , 
    .A3 ( rx_link_in[11] ) , .ZN ( n19 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFR_X1 state_reg ( .D ( n32 ) , .CK ( clk ) , .RN ( rst_n ) , .Q ( state ) , 
    .QN ( n3 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFR_X1 rx_error_reg ( .D ( N10 ) , .CK ( clk ) , .RN ( rst_n ) , 
    .Q ( rx_error ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFR_X1 rx_valid_reg ( .D ( N11 ) , .CK ( clk ) , .RN ( rst_n ) , 
    .Q ( rx_valid ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INV_X1 U3 ( .A ( word_err ) , .ZN ( n2 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INV_X1 U4 ( .A ( n15 ) , .ZN ( n1 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
OAI21_X1 U5 ( .B1 ( word_err ) , .B2 ( n16 ) , .A ( n15 ) , .ZN ( N11 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
NOR3_X1 U6 ( .A1 ( n110 ) , .A2 ( n8 ) , .A3 ( n9 ) , .ZN ( n17 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
NOR4_X1 U7 ( .A1 ( n19 ) , .A2 ( n4 ) , .A3 ( rx_link_in[8] ) , 
    .A4 ( rx_link_in[6] ) , .ZN ( n18 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INV_X1 U8 ( .A ( rx_link_in[14] ) , .ZN ( n4 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INV_X1 U9 ( .A ( rx_link_in[7] ) , .ZN ( n110 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
INV_X1 U10 ( .A ( rx_link_in[9] ) , .ZN ( n9 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INV_X1 U11 ( .A ( rx_link_in[10] ) , .ZN ( n8 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
NAND2_X1 U12 ( .A1 ( state ) , .A2 ( n2 ) , .ZN ( n15 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
OAI22_X1 U13 ( .A1 ( n15 ) , .A2 ( n14 ) , .B1 ( n1 ) , .B2 ( n20 ) , 
    .ZN ( n42 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INV_X1 U14 ( .A ( rx_link_in[4] ) , .ZN ( n14 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
OAI22_X1 U15 ( .A1 ( n15 ) , .A2 ( n13 ) , .B1 ( n1 ) , .B2 ( n21 ) , 
    .ZN ( n41 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INV_X1 U16 ( .A ( rx_link_in[5] ) , .ZN ( n13 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
OAI22_X1 U17 ( .A1 ( n15 ) , .A2 ( n12 ) , .B1 ( n1 ) , .B2 ( n22 ) , 
    .ZN ( n40 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INV_X1 U18 ( .A ( rx_link_in[6] ) , .ZN ( n12 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
OAI22_X1 U19 ( .A1 ( n15 ) , .A2 ( n110 ) , .B1 ( n1 ) , .B2 ( n23 ) , 
    .ZN ( n39 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
OAI22_X1 U20 ( .A1 ( n15 ) , .A2 ( n100 ) , .B1 ( n1 ) , .B2 ( n24 ) , 
    .ZN ( n38 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INV_X1 U21 ( .A ( rx_link_in[8] ) , .ZN ( n100 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
OAI22_X1 U22 ( .A1 ( n15 ) , .A2 ( n9 ) , .B1 ( n1 ) , .B2 ( n25 ) , 
    .ZN ( n37 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
OAI22_X1 U23 ( .A1 ( n15 ) , .A2 ( n8 ) , .B1 ( n1 ) , .B2 ( n26 ) , 
    .ZN ( n36 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
OAI22_X1 U24 ( .A1 ( n15 ) , .A2 ( n7 ) , .B1 ( n1 ) , .B2 ( n27 ) , 
    .ZN ( n35 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INV_X1 U25 ( .A ( rx_link_in[11] ) , .ZN ( n7 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
OAI22_X1 U26 ( .A1 ( n15 ) , .A2 ( n6 ) , .B1 ( n1 ) , .B2 ( n28 ) , 
    .ZN ( n34 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INV_X1 U27 ( .A ( rx_link_in[12] ) , .ZN ( n6 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
OAI22_X1 U28 ( .A1 ( n15 ) , .A2 ( n5 ) , .B1 ( n1 ) , .B2 ( n29 ) , 
    .ZN ( n33 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INV_X1 U29 ( .A ( rx_link_in[13] ) , .ZN ( n5 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
OAI22_X1 U30 ( .A1 ( n15 ) , .A2 ( n4 ) , .B1 ( n1 ) , .B2 ( n30 ) , 
    .ZN ( n31 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AOI21_X1 U31 ( .B1 ( n3 ) , .B2 ( n16 ) , .A ( n2 ) , .ZN ( N10 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
NOR3_X1 U32 ( .A1 ( n16 ) , .A2 ( word_err ) , .A3 ( state ) , .ZN ( n32 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
endmodule


module tx ( clk , rst_n , tx_start , tx_data , tx_busy , tx_link_out , VDD , 
    VSS ) ;
input  clk ;
input  rst_n ;
input  tx_start ;
input  [10:0] tx_data ;
output tx_busy ;
output [14:0] tx_link_out ;
input  VDD ;
input  VSS ;

DFFR_X1 current_state_reg_0_ ( .D ( n59 ) , .CK ( clk ) , .RN ( rst_n ) , 
    .Q ( n47 ) , .QN ( n6 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2_X1 U49 ( .A ( n34 ) , .B ( n35 ) , .Z ( n33 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
XOR2_X1 U50 ( .A ( n31 ) , .B ( n36 ) , .Z ( n35 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
XOR2_X1 U51 ( .A ( n1 ) , .B ( n7 ) , .Z ( n31 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
XOR2_X1 U52 ( .A ( n13 ) , .B ( n37 ) , .Z ( n34 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
XOR2_X1 U53 ( .A ( n3 ) , .B ( n17 ) , .Z ( n37 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
XOR2_X1 U54 ( .A ( n39 ) , .B ( n40 ) , .Z ( n38 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
XOR2_X1 U55 ( .A ( n41 ) , .B ( n29 ) , .Z ( n40 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
XOR2_X1 U56 ( .A ( n9 ) , .B ( n13 ) , .Z ( n29 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
XOR2_X1 U57 ( .A ( n15 ) , .B ( n42 ) , .Z ( n39 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
XOR2_X1 U58 ( .A ( n5 ) , .B ( n3 ) , .Z ( n42 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
XOR2_X1 U59 ( .A ( n44 ) , .B ( n45 ) , .Z ( n43 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
XOR2_X1 U60 ( .A ( n32 ) , .B ( n36 ) , .Z ( n45 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
XOR2_X1 U61 ( .A ( n11 ) , .B ( n15 ) , .Z ( n36 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
XOR2_X1 U62 ( .A ( n21 ) , .B ( n41 ) , .Z ( n32 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
XOR2_X1 U63 ( .A ( n19 ) , .B ( n17 ) , .Z ( n41 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
XOR2_X1 U64 ( .A ( n7 ) , .B ( n5 ) , .Z ( n44 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
DFFR_X1 current_state_reg_1_ ( .D ( n4 ) , .CK ( clk ) , .RN ( rst_n ) , 
    .QN ( n46 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFR_X1 data_reg_reg_10_ ( .D ( n48 ) , .CK ( clk ) , .RN ( rst_n ) , 
    .QN ( n1 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFR_X1 data_reg_reg_9_ ( .D ( n49 ) , .CK ( clk ) , .RN ( rst_n ) , 
    .QN ( n3 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFR_X1 data_reg_reg_8_ ( .D ( n50 ) , .CK ( clk ) , .RN ( rst_n ) , 
    .QN ( n5 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFR_X1 data_reg_reg_7_ ( .D ( n51 ) , .CK ( clk ) , .RN ( rst_n ) , 
    .QN ( n7 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFR_X1 data_reg_reg_6_ ( .D ( n52 ) , .CK ( clk ) , .RN ( rst_n ) , 
    .QN ( n9 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFR_X1 data_reg_reg_5_ ( .D ( n53 ) , .CK ( clk ) , .RN ( rst_n ) , 
    .QN ( n11 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFR_X1 data_reg_reg_4_ ( .D ( n54 ) , .CK ( clk ) , .RN ( rst_n ) , 
    .QN ( n13 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFR_X1 data_reg_reg_3_ ( .D ( n55 ) , .CK ( clk ) , .RN ( rst_n ) , 
    .QN ( n15 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFR_X1 data_reg_reg_2_ ( .D ( n56 ) , .CK ( clk ) , .RN ( rst_n ) , 
    .QN ( n17 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFR_X1 data_reg_reg_1_ ( .D ( n57 ) , .CK ( clk ) , .RN ( rst_n ) , 
    .QN ( n19 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFR_X1 data_reg_reg_0_ ( .D ( n58 ) , .CK ( clk ) , .RN ( rst_n ) , 
    .QN ( n21 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
OAI21_X1 U3 ( .B1 ( n26 ) , .B2 ( n38 ) , .A ( n27 ) , 
    .ZN ( tx_link_out[1] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
OAI21_X1 U4 ( .B1 ( n26 ) , .B2 ( n33 ) , .A ( n27 ) , 
    .ZN ( tx_link_out[2] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
OAI21_X1 U5 ( .B1 ( n26 ) , .B2 ( n28 ) , .A ( n27 ) , 
    .ZN ( tx_link_out[3] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XNOR2_X1 U6 ( .A ( n29 ) , .B ( n30 ) , .ZN ( n28 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
XNOR2_X1 U7 ( .A ( n31 ) , .B ( n32 ) , .ZN ( n30 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
INV_X1 U8 ( .A ( n59 ) , .ZN ( n2 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INV_X1 U9 ( .A ( n27 ) , .ZN ( n4 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2_X1 U10 ( .A1 ( n27 ) , .A2 ( n26 ) , .ZN ( tx_busy ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
NOR2_X1 U11 ( .A1 ( n17 ) , .A2 ( n26 ) , .ZN ( tx_link_out[6] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
NOR2_X1 U12 ( .A1 ( n13 ) , .A2 ( n26 ) , .ZN ( tx_link_out[8] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
OAI21_X1 U13 ( .B1 ( n7 ) , .B2 ( n26 ) , .A ( n27 ) , 
    .ZN ( tx_link_out[11] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
OAI21_X1 U14 ( .B1 ( n1 ) , .B2 ( n26 ) , .A ( n27 ) , 
    .ZN ( tx_link_out[14] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
OAI21_X1 U15 ( .B1 ( n3 ) , .B2 ( n26 ) , .A ( n27 ) , 
    .ZN ( tx_link_out[13] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
OAI21_X1 U16 ( .B1 ( n21 ) , .B2 ( n26 ) , .A ( n27 ) , 
    .ZN ( tx_link_out[4] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
OR2_X1 U17 ( .A1 ( n46 ) , .A2 ( n47 ) , .ZN ( n26 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
NAND2_X1 U18 ( .A1 ( n46 ) , .A2 ( n47 ) , .ZN ( n27 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
OAI21_X1 U19 ( .B1 ( n15 ) , .B2 ( n26 ) , .A ( n27 ) , 
    .ZN ( tx_link_out[7] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NOR2_X1 U20 ( .A1 ( n26 ) , .A2 ( n43 ) , .ZN ( tx_link_out[0] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
OAI21_X1 U21 ( .B1 ( n19 ) , .B2 ( n26 ) , .A ( n27 ) , 
    .ZN ( tx_link_out[5] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
OAI21_X1 U22 ( .B1 ( n9 ) , .B2 ( n26 ) , .A ( n27 ) , 
    .ZN ( tx_link_out[10] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
OAI21_X1 U23 ( .B1 ( n11 ) , .B2 ( n26 ) , .A ( n27 ) , 
    .ZN ( tx_link_out[9] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
OAI21_X1 U24 ( .B1 ( n5 ) , .B2 ( n26 ) , .A ( n27 ) , 
    .ZN ( tx_link_out[12] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AND2_X1 U25 ( .A1 ( tx_start ) , .A2 ( n6 ) , .ZN ( n59 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
OAI22_X1 U26 ( .A1 ( n21 ) , .A2 ( n59 ) , .B1 ( n2 ) , .B2 ( n25 ) , 
    .ZN ( n58 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INV_X1 U27 ( .A ( tx_data[0] ) , .ZN ( n25 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
OAI22_X1 U28 ( .A1 ( n19 ) , .A2 ( n59 ) , .B1 ( n2 ) , .B2 ( n24 ) , 
    .ZN ( n57 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INV_X1 U29 ( .A ( tx_data[1] ) , .ZN ( n24 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
OAI22_X1 U30 ( .A1 ( n17 ) , .A2 ( n59 ) , .B1 ( n2 ) , .B2 ( n23 ) , 
    .ZN ( n56 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INV_X1 U31 ( .A ( tx_data[2] ) , .ZN ( n23 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
OAI22_X1 U32 ( .A1 ( n15 ) , .A2 ( n59 ) , .B1 ( n2 ) , .B2 ( n22 ) , 
    .ZN ( n55 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INV_X1 U33 ( .A ( tx_data[3] ) , .ZN ( n22 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
OAI22_X1 U34 ( .A1 ( n13 ) , .A2 ( n59 ) , .B1 ( n2 ) , .B2 ( n20 ) , 
    .ZN ( n54 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INV_X1 U35 ( .A ( tx_data[4] ) , .ZN ( n20 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
OAI22_X1 U36 ( .A1 ( n11 ) , .A2 ( n59 ) , .B1 ( n2 ) , .B2 ( n18 ) , 
    .ZN ( n53 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INV_X1 U37 ( .A ( tx_data[5] ) , .ZN ( n18 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
OAI22_X1 U38 ( .A1 ( n9 ) , .A2 ( n59 ) , .B1 ( n2 ) , .B2 ( n16 ) , 
    .ZN ( n52 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INV_X1 U39 ( .A ( tx_data[6] ) , .ZN ( n16 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
OAI22_X1 U40 ( .A1 ( n7 ) , .A2 ( n59 ) , .B1 ( n2 ) , .B2 ( n14 ) , 
    .ZN ( n51 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INV_X1 U41 ( .A ( tx_data[7] ) , .ZN ( n14 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
OAI22_X1 U42 ( .A1 ( n5 ) , .A2 ( n59 ) , .B1 ( n2 ) , .B2 ( n12 ) , 
    .ZN ( n50 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INV_X1 U43 ( .A ( tx_data[8] ) , .ZN ( n12 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
OAI22_X1 U44 ( .A1 ( n3 ) , .A2 ( n59 ) , .B1 ( n2 ) , .B2 ( n10 ) , 
    .ZN ( n49 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INV_X1 U45 ( .A ( tx_data[9] ) , .ZN ( n10 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
OAI22_X1 U46 ( .A1 ( n1 ) , .A2 ( n59 ) , .B1 ( n2 ) , .B2 ( n8 ) , 
    .ZN ( n48 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INV_X1 U47 ( .A ( tx_data[10] ) , .ZN ( n8 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
endmodule


module transceiver ( clk , rst_n , tx_start , tx_data , tx_busy , rx_data , 
    rx_valid , rx_error , VDD , VSS ) ;
input  clk ;
input  rst_n ;
input  tx_start ;
input  [10:0] tx_data ;
output tx_busy ;
output [10:0] rx_data ;
output rx_valid ;
output rx_error ;
input  VDD ;
input  VSS ;

wire [14:0] link_data ;

tx tx_inst ( .clk ( clk ) , .rst_n ( eco_net ) , .tx_start ( eco_net_0 ) ,
    .tx_data ( { eco_net_1_0 , eco_net_2_0 , eco_net_3_0 , eco_net_4_0 , 
        eco_net_5_0 , eco_net_6_0 , eco_net_7_0 , eco_net_8_0 , eco_net_9_0 , 
        eco_net_10_0 , eco_net_11_0 } ) ,
    .tx_busy ( eco_net_12_0 ) , .tx_link_out ( link_data ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
rx rx_inst ( .clk ( clk ) , .rst_n ( eco_net ) , .rx_link_in ( link_data ) ,
    .rx_data ( { eco_net_14_0 , eco_net_16_0 , eco_net_18_0 , eco_net_20_0 , 
        eco_net_22_0 , eco_net_24_0 , eco_net_26_0 , eco_net_28_0 , 
        eco_net_30_0 , eco_net_32_0 , eco_net_34_0 } ) ,
    .rx_valid ( eco_net_36_0 ) , .rx_error ( eco_net_38_0 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
BUF_X1 eco_cell ( .A ( rst_n ) , .Z ( eco_net ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
BUF_X1 eco_cell_0 ( .A ( tx_start ) , .Z ( eco_net_0 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
BUF_X1 eco_cell_1_0 ( .A ( tx_data[10] ) , .Z ( eco_net_1_0 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
BUF_X1 eco_cell_2_0 ( .A ( tx_data[9] ) , .Z ( eco_net_2_0 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
BUF_X1 eco_cell_3_0 ( .A ( tx_data[8] ) , .Z ( eco_net_3_0 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
BUF_X1 eco_cell_4_0 ( .A ( tx_data[7] ) , .Z ( eco_net_4_0 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
BUF_X1 eco_cell_5_0 ( .A ( tx_data[6] ) , .Z ( eco_net_5_0 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
BUF_X1 eco_cell_6_0 ( .A ( tx_data[5] ) , .Z ( eco_net_6_0 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
BUF_X1 eco_cell_7_0 ( .A ( tx_data[4] ) , .Z ( eco_net_7_0 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
BUF_X1 eco_cell_8_0 ( .A ( tx_data[3] ) , .Z ( eco_net_8_0 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
BUF_X1 eco_cell_9_0 ( .A ( tx_data[2] ) , .Z ( eco_net_9_0 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
BUF_X1 eco_cell_10_0 ( .A ( tx_data[1] ) , .Z ( eco_net_10_0 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
BUF_X1 eco_cell_11_0 ( .A ( tx_data[0] ) , .Z ( eco_net_11_0 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
BUF_X1 eco_cell_13_0 ( .A ( eco_net_12_0 ) , .Z ( tx_busy ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
BUF_X1 eco_cell_15_0 ( .A ( eco_net_14_0 ) , .Z ( rx_data[10] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
BUF_X1 eco_cell_17_0 ( .A ( eco_net_16_0 ) , .Z ( rx_data[9] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
BUF_X1 eco_cell_19_0 ( .A ( eco_net_18_0 ) , .Z ( rx_data[8] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
BUF_X1 eco_cell_21_0 ( .A ( eco_net_20_0 ) , .Z ( rx_data[7] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
BUF_X1 eco_cell_23_0 ( .A ( eco_net_22_0 ) , .Z ( rx_data[6] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
BUF_X1 eco_cell_25_0 ( .A ( eco_net_24_0 ) , .Z ( rx_data[5] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
BUF_X1 eco_cell_27_0 ( .A ( eco_net_26_0 ) , .Z ( rx_data[4] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
BUF_X1 eco_cell_29_0 ( .A ( eco_net_28_0 ) , .Z ( rx_data[3] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
BUF_X1 eco_cell_31_0 ( .A ( eco_net_30_0 ) , .Z ( rx_data[2] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
BUF_X1 eco_cell_33_0 ( .A ( eco_net_32_0 ) , .Z ( rx_data[1] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
BUF_X1 eco_cell_35_0 ( .A ( eco_net_34_0 ) , .Z ( rx_data[0] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
BUF_X1 eco_cell_37_0 ( .A ( eco_net_36_0 ) , .Z ( rx_valid ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
BUF_X1 eco_cell_39_0 ( .A ( eco_net_38_0 ) , .Z ( rx_error ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
endmodule


