//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2024.1.1 (win64) Build 5094488 Fri Jun 14 08:59:21 MDT 2024
//Date        : Mon Sep 23 18:44:12 2024
//Host        : LAPTOP-CPG21JVT running 64-bit major release  (build 9200)
//Command     : generate_target system_wrapper.bd
//Design      : system_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module system_wrapper
   (LED_tri_io,
    UART_rxd,
    UART_txd,
    sys_clk_clk_n,
    sys_clk_clk_p,
    sys_rst_n);
  inout [6:0]LED_tri_io;
  input UART_rxd;
  output UART_txd;
  input sys_clk_clk_n;
  input sys_clk_clk_p;
  input sys_rst_n;

  wire [0:0]LED_tri_i_0;
  wire [1:1]LED_tri_i_1;
  wire [2:2]LED_tri_i_2;
  wire [3:3]LED_tri_i_3;
  wire [4:4]LED_tri_i_4;
  wire [5:5]LED_tri_i_5;
  wire [6:6]LED_tri_i_6;
  wire [0:0]LED_tri_io_0;
  wire [1:1]LED_tri_io_1;
  wire [2:2]LED_tri_io_2;
  wire [3:3]LED_tri_io_3;
  wire [4:4]LED_tri_io_4;
  wire [5:5]LED_tri_io_5;
  wire [6:6]LED_tri_io_6;
  wire [0:0]LED_tri_o_0;
  wire [1:1]LED_tri_o_1;
  wire [2:2]LED_tri_o_2;
  wire [3:3]LED_tri_o_3;
  wire [4:4]LED_tri_o_4;
  wire [5:5]LED_tri_o_5;
  wire [6:6]LED_tri_o_6;
  wire [0:0]LED_tri_t_0;
  wire [1:1]LED_tri_t_1;
  wire [2:2]LED_tri_t_2;
  wire [3:3]LED_tri_t_3;
  wire [4:4]LED_tri_t_4;
  wire [5:5]LED_tri_t_5;
  wire [6:6]LED_tri_t_6;
  wire UART_rxd;
  wire UART_txd;
  wire sys_clk_clk_n;
  wire sys_clk_clk_p;
  wire sys_rst_n;

  IOBUF LED_tri_iobuf_0
       (.I(LED_tri_o_0),
        .IO(LED_tri_io[0]),
        .O(LED_tri_i_0),
        .T(LED_tri_t_0));
  IOBUF LED_tri_iobuf_1
       (.I(LED_tri_o_1),
        .IO(LED_tri_io[1]),
        .O(LED_tri_i_1),
        .T(LED_tri_t_1));
  IOBUF LED_tri_iobuf_2
       (.I(LED_tri_o_2),
        .IO(LED_tri_io[2]),
        .O(LED_tri_i_2),
        .T(LED_tri_t_2));
  IOBUF LED_tri_iobuf_3
       (.I(LED_tri_o_3),
        .IO(LED_tri_io[3]),
        .O(LED_tri_i_3),
        .T(LED_tri_t_3));
  IOBUF LED_tri_iobuf_4
       (.I(LED_tri_o_4),
        .IO(LED_tri_io[4]),
        .O(LED_tri_i_4),
        .T(LED_tri_t_4));
  IOBUF LED_tri_iobuf_5
       (.I(LED_tri_o_5),
        .IO(LED_tri_io[5]),
        .O(LED_tri_i_5),
        .T(LED_tri_t_5));
  IOBUF LED_tri_iobuf_6
       (.I(LED_tri_o_6),
        .IO(LED_tri_io[6]),
        .O(LED_tri_i_6),
        .T(LED_tri_t_6));
  system system_i
       (.LED_tri_i({LED_tri_i_6,LED_tri_i_5,LED_tri_i_4,LED_tri_i_3,LED_tri_i_2,LED_tri_i_1,LED_tri_i_0}),
        .LED_tri_o({LED_tri_o_6,LED_tri_o_5,LED_tri_o_4,LED_tri_o_3,LED_tri_o_2,LED_tri_o_1,LED_tri_o_0}),
        .LED_tri_t({LED_tri_t_6,LED_tri_t_5,LED_tri_t_4,LED_tri_t_3,LED_tri_t_2,LED_tri_t_1,LED_tri_t_0}),
        .UART_rxd(UART_rxd),
        .UART_txd(UART_txd),
        .sys_clk_clk_n(sys_clk_clk_n),
        .sys_clk_clk_p(sys_clk_clk_p),
        .sys_rst_n(sys_rst_n));
endmodule
