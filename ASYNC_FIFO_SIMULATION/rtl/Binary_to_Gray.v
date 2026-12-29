`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/29/2026 08:04:56 AM
// Design Name: 
// Module Name: Binary_to_Gray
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


module Binary_to_Gray(

    input wire clk,
    input wire reset_n,
    input wire [4:0] binary,

    output reg [4:0] gray

);

always @(posedge clk or negedge reset_n)
begin
    if (!reset_n)
        gray <= 5'b00000;
    else
        gray <= binary ^ (binary >> 1);
end

endmodule