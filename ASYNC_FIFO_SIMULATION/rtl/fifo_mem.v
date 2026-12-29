`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/29/2026 07:54:27 AM
// Design Name: 
// Module Name: fifo_mem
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


module fifo_mem(

input wire w_clk,
input wire w_en_mem,
input wire [3:0] w_addr,
input wire [7:0] w_data,
input wire r_reset_n,

input wire r_clk,
input wire r_en_mem,
input wire [3:0] r_addr,
output reg [7:0] r_data


    );
    
    
    reg [7:0] mem [0:15];
    
    
    // write operation
    
    always@(posedge w_clk)begin
    if(w_en_mem) begin
    mem [w_addr] <= w_data;
    end
    end
   
   /// read operation
always @(posedge r_clk or negedge r_reset_n)
begin
    if (!r_reset_n)
        r_data <= 8'h00;
    else if (r_en_mem)
        r_data <= mem[r_addr];
end
    
endmodule
