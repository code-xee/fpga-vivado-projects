`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/29/2026 08:54:12 AM
// Design Name: 
// Module Name: wr_ptr_full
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


module wr_ptr_full(

input wire w_clk,
input wire w_reset_n,
input wire w_en,

input wire [4:0] r_ptr_w_clk, /// from read side

output reg [4:0] w_ptr,
output wire [4:0] w_ptr_next,
output wire [3:0] w_addr,
output wire full

    );
    
    
  assign w_addr = w_ptr[3:0];
  
  assign full = ({~w_ptr[4], w_ptr[3:0]} == r_ptr_w_clk );  //compare w_ptr with r_ptr
  
  assign w_ptr_next = w_ptr + (w_en && !full); //counter
  
  always@(posedge w_clk or negedge w_reset_n) begin
    if(!w_reset_n) begin
            w_ptr <= 5'b00000;
    end
    else begin
            w_ptr <= w_ptr_next;
    end
  end
    
    
    
endmodule
