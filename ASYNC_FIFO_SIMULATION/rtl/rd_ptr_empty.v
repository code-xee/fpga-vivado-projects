`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/29/2026 09:31:56 AM
// Design Name: 
// Module Name: rd_ptr_empty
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


module rd_ptr_empty(

input wire r_clk,
input wire r_reset_n,
input wire r_en,

input wire [4:0] w_ptr_rd_clk,

output reg [4:0] r_ptr,
output wire [4:0] r_ptr_next,
output wire [3:0] r_addr,
output wire empty
    );
    
    
   assign r_addr = r_ptr[3:0];
   
   assign empty = (r_ptr == w_ptr_rd_clk);
   
   assign r_ptr_next = r_ptr + (r_en && !empty); 
    
    
    always@(posedge r_clk or negedge r_reset_n)begin
    if(!r_reset_n) begin
        r_ptr <= 5'b00000;
    end
    else begin
        r_ptr <= r_ptr_next;
    end
    
    end
    
endmodule
