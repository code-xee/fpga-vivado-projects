`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05.03.2024 07:25:37
// Design Name: 
// Module Name: FFT_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module FFT_tb();

  wire [31:0]S_0;
  reg clk;
  wire [31:0]data_in_fft;
  wire [31:0]data_out_fft;
  wire m_axis_data_tlast_0;
  wire m_axis_data_tvalid_0;
  FFT_wrapper uut
   (.S_0(S_0),
   .m_axis_data_tlast_0(m_axis_data_tlast_0),
   .m_axis_data_tvalid_0(m_axis_data_tvalid_0),
    .clk(clk),
    .data_in_fft(data_in_fft),
    .data_out_fft(data_out_fft)
    );
  
  initial 
  begin
  clk=1;
  
  forever begin
  #5
  clk=~clk;
  end
  
  end
  endmodule
  
