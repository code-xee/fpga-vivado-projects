//Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2019.1 (win64) Build 2552052 Fri May 24 14:49:42 MDT 2019
//Date        : Tue Mar  5 14:01:22 2024
//Host        : XEE running 64-bit major release  (build 9200)
//Command     : generate_target FFT_wrapper.bd
//Design      : FFT_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module FFT_wrapper
   (S_0,
    clk,
    data_in_fft,
    data_out_fft,
    m_axis_data_tlast_0,
    m_axis_data_tvalid_0);
  output [31:0]S_0;
  input clk;
  output [31:0]data_in_fft;
  output [31:0]data_out_fft;
  output m_axis_data_tlast_0;
  output m_axis_data_tvalid_0;

  wire [31:0]S_0;
  wire clk;
  wire [31:0]data_in_fft;
  wire [31:0]data_out_fft;
  wire m_axis_data_tlast_0;
  wire m_axis_data_tvalid_0;

  FFT FFT_i
       (.S_0(S_0),
        .clk(clk),
        .data_in_fft(data_in_fft),
        .data_out_fft(data_out_fft),
        .m_axis_data_tlast_0(m_axis_data_tlast_0),
        .m_axis_data_tvalid_0(m_axis_data_tvalid_0));
endmodule
