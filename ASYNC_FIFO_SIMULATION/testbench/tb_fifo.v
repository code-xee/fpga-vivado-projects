`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/29/2026 10:44:29 AM
// Design Name: 
// Module Name: tb_fifo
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


module tb_fifo;

    // Inputs
    reg w_clk = 0;
    reg r_clk = 0;
    reg reset_n = 0;
    reg w_en = 0;
    reg r_en = 0;
    reg [7:0] w_data = 0;

    // Outputs
    wire [7:0] r_data;
    wire full;
    wire empty;

    integer i = 0;

    // DUT Instantiation
    async_fifo_bd_wrapper dut (

        .w_clk(w_clk),
        .r_clk(r_clk),
        .reset_n(reset_n),
        .w_en(w_en),
        .r_en(r_en),
        .w_data(w_data),
        .r_data(r_data),
        .full(full),
        .empty(empty)

    );

    // Clock generation
    always #5  w_clk = ~w_clk;  // 100 MHz
    always #10 r_clk = ~r_clk;  // 50 MHz

    initial
    begin

        // Step 1: Reset FIFO
        #100;
        reset_n = 1;

        repeat (4) @(negedge r_clk);

        if (empty !== 1 || full !== 0)
        begin
            $display("FAIL: Incorrect reset");
            $finish;
        end

        // Step 2: Write 16 bytes
        @(negedge w_clk);
        w_en = 1;

        for (i = 1; i <= 16; i = i + 1)
        begin
            w_data = i[7:0];
            @(negedge w_clk);
        end

        w_en = 0;

        // Step 3: Check full flag
        if (full !== 1)
        begin
            $display("FAIL: FIFO not full");
            $finish;
        end

        // Wait for synchronization
        repeat (4) @(negedge r_clk);

        // Step 4: Read 16 bytes
        r_en = 1;

        for (i = 1; i <= 16; i = i + 1)
        begin
            if (empty !== 0)
            begin
                $display("FAIL: FIFO empty too early");
                $finish;
            end

            @(negedge r_clk);

            if (r_data !== i[7:0])
            begin
                $display("FAIL: Expected %h Got %h",
                          i[7:0], r_data);
                $finish;
            end
        end

        r_en = 0;

        #1;

        // Step 5: Check final flags
        if (empty !== 1 || full !== 0)
            $display("FAIL: Incorrect final flags");
        else
            $display("PASS: All 16 bytes matched");

        $finish;

    end

endmodule