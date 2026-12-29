`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/29/2026 10:11:18 AM
// Design Name: 
// Module Name: fifo_enable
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


module fifo_enable(

input wire en,
input wire flag,
input wire  reset_n,

output wire en_mem

    );
    
    
    assign en_mem = en && !flag && reset_n;
    
    
endmodule
