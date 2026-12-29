//Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2019.1 (win64) Build 2552052 Fri May 24 14:49:42 MDT 2019
//Date        : Tue Dec 29 10:39:54 2026
//Host        : DESKTOP-7KH44P8 running 64-bit major release  (build 9200)
//Command     : generate_target async_fifo_bd_wrapper.bd
//Design      : async_fifo_bd_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module async_fifo_bd_wrapper
   (empty,
    full,
    r_clk,
    r_data,
    r_en,
    reset_n,
    w_clk,
    w_data,
    w_en);
  output empty;
  output full;
  input r_clk;
  output [7:0]r_data;
  input r_en;
  input reset_n;
  input w_clk;
  input [7:0]w_data;
  input w_en;

  wire empty;
  wire full;
  wire r_clk;
  wire [7:0]r_data;
  wire r_en;
  wire reset_n;
  wire w_clk;
  wire [7:0]w_data;
  wire w_en;

  async_fifo_bd async_fifo_bd_i
       (.empty(empty),
        .full(full),
        .r_clk(r_clk),
        .r_data(r_data),
        .r_en(r_en),
        .reset_n(reset_n),
        .w_clk(w_clk),
        .w_data(w_data),
        .w_en(w_en));
endmodule
