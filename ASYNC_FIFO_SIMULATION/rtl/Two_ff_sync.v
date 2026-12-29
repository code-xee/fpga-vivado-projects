`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/29/2026 08:44:47 AM
// Design Name: 
// Module Name: Two_ff_sync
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



module Two_ff_sync(

    input wire clk,
    input wire reset_n,

    input wire [4:0] data_in,
    output wire [4:0] data_out

);

(* ASYNC_REG = "TRUE" *) reg [4:0] data_reg_1;
(* ASYNC_REG = "TRUE" *) reg [4:0] data_reg_2;

always @(posedge clk or negedge reset_n)
begin
    if (!reset_n)
    begin
        data_reg_1 <= 5'b00000;
        data_reg_2 <= 5'b00000;
    end
    else
    begin
        data_reg_1 <= data_in;
        data_reg_2 <= data_reg_1;
    end
end

assign data_out = data_reg_2;

endmodule
