`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 31.01.2026 15:32:07
// Design Name: 
// Module Name: uart_top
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


module uart_top (
    input  wire clk,
    input  wire rst,
    input  wire tx_start,
    input  wire [7:0] tx_data,
    output wire tx_line,
    output wire tx_busy,
    output wire [7:0] rx_data,
    output wire rx_valid
);

    wire baud_tick;

    baud_gen u_baud (
        .clk(clk),
        .rst(rst),
        .baud_tick(baud_tick)
    );

    uart_tx u_tx (
        .clk(clk),
        .rst(rst),
        .baud_tick(baud_tick),
        .tx_start(tx_start),
        .tx_data(tx_data),
        .tx_line(tx_line),
        .tx_busy(tx_busy)
    );

    uart_rx u_rx (
    .clk(clk),
    .rst(rst),
    .rx_line(tx_line),
    .rx_data(rx_data),
    .rx_valid(rx_valid)
);

endmodule


