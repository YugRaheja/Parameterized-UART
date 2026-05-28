`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 31.01.2026 15:33:05
// Design Name: 
// Module Name: uart_tb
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



module uart_tb;

    // Testbench signals
    reg clk;
    reg rst;
    reg tx_start;
    reg [7:0] tx_data;

    wire tx_line;
    wire tx_busy;
    wire [7:0] rx_data;
    wire rx_valid;

    // DUT instantiation
    uart_top uut (
        .clk(clk),
        .rst(rst),
        .tx_start(tx_start),
        .tx_data(tx_data),
        .tx_line(tx_line),
        .tx_busy(tx_busy),
        .rx_data(rx_data),
        .rx_valid(rx_valid)
    );

    // 50 MHz clock (20 ns period)
    always #10 clk = ~clk;

    initial begin
        // Init
        clk = 0;
        rst = 1;
        tx_start = 0;
        tx_data = 8'h00;

        // Reset
        #200;
        rst = 0;

        // Send byte
        #200;
        tx_data  = 8'hA5;
        tx_start = 1;
        #40;
        tx_start = 0;

        // Wait for RX
        wait (rx_valid);
        $display("UART RX DATA = %h", rx_data);

        #1000;
        $finish;
    end

endmodule

