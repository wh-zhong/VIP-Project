`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/03/2026 03:17:22 PM
// Design Name: 
// Module Name: firing_servo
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


module firing_servo#(
    parameter CLK_HZ = 100_000_000,
    parameter FIRE_POS = 200_000,
    parameter HOLD_POS = 100_000
)(
    input   logic        clk,
    input   logic        rst,
    input   logic        fire,
    output  logic        servo_out
);
    localparam PERIOD = CLK_HZ / 50;   // 20 ms = 2,000,000 cycles

    logic [20:0] count;                // needs 21 bits for 2,000,000

    logic [17:0] pulse_cycles;

    always_ff @(posedge clk) begin
        if (rst || count == PERIOD - 1)
            count <= '0;
        else
            count <= count + 1;
    end

    always_comb begin
        if (fire) 
            pulse_cycles = FIRE_POS;
        else
            pulse_cycles = HOLD_POS;
    end

    always_ff @(posedge clk)
        servo_out <= (count < pulse_cycles);
endmodule