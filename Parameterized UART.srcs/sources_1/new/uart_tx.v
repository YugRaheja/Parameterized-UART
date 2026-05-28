`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 31.01.2026 15:27:13
// Design Name: 
// Module Name: uart_tx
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


module uart_tx (
    input  wire clk,
    input  wire rst,
    input  wire baud_tick,
    input  wire tx_start,
    input  wire [7:0] tx_data,
    output reg  tx_line,
    output reg  tx_busy
);

    // FSM states
    parameter IDLE  = 2'b00;
    parameter START = 2'b01;
    parameter DATA  = 2'b10;
    parameter STOP  = 2'b11;

    reg [1:0] state;
    reg [3:0] bit_cnt;
    reg [7:0] shift_reg;
    reg       tx_req;   // <<< START REQUEST LATCH

    // Latch tx_start
    always @(posedge clk or posedge rst) begin
        if (rst)
            tx_req <= 1'b0;
        else if (tx_start)
            tx_req <= 1'b1;
        else if (state == START)
            tx_req <= 1'b0;
    end

    // TX FSM
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state    <= IDLE;
            tx_line  <= 1'b1;
            tx_busy  <= 1'b0;
            bit_cnt  <= 0;
        end 
        else if (baud_tick) begin
            case (state)
                IDLE: begin
                    tx_line <= 1'b1;
                    tx_busy <= 1'b0;
                    if (tx_req) begin
                        shift_reg <= tx_data;
                        state <= START;
                    end
                end

                START: begin
                    tx_line <= 1'b0;
                    tx_busy <= 1'b1;
                    bit_cnt <= 0;
                    state   <= DATA;
                end

                DATA: begin
                    tx_line   <= shift_reg[0];
                    shift_reg <= shift_reg >> 1;
                    bit_cnt   <= bit_cnt + 1;
                    if (bit_cnt == 7)
                        state <= STOP;
                end

                STOP: begin
                    tx_line <= 1'b1;
                    state   <= IDLE;
                end
            endcase
        end
    end
endmodule

