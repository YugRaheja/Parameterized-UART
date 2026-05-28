`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 31.01.2026 15:25:40
// Design Name: 
// Module Name: baud_gen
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


module baud_gen #(
    parameter CLOCK_FREQ = 50_000_000,
    parameter BAUD_RATE  = 9600
)(
    input  wire clk,
    input  wire rst,
    output reg  baud_tick
);

    localparam integer BAUD_DIV = CLOCK_FREQ / BAUD_RATE;
    integer count;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            count     <= 0;
            baud_tick <= 0;
        end else if (count == BAUD_DIV-1) begin
            count     <= 0;
            baud_tick <= 1'b1;
        end else begin
            count     <= count + 1;
            baud_tick <= 1'b0;
        end
    end
endmodule


