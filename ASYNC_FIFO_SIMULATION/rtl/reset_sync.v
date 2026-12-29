`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/29/2026 10:04:28 AM
// Design Name: 
// Module Name: reset_sync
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


module reset_sync(

    input wire clk,
    input wire areset_n,

    output wire sreset_n

);

(* ASYNC_REG = "TRUE" *) reg [1:0] sync_ff;

always @(posedge clk or negedge areset_n)
begin
    if (!areset_n)
        sync_ff <= 2'b00;
    else
        sync_ff <= {sync_ff[0], 1'b1};
end

assign sreset_n = sync_ff[1];

endmodule
