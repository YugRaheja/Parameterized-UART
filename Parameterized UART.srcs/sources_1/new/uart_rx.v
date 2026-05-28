`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 31.01.2026 15:30:50
// Design Name: 
// Module Name: uart_rx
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


module uart_rx #(
    parameter CLOCK_FREQ = 50_000_000,
    parameter BAUD_RATE  = 9600
)(
    input  wire clk,
    input  wire rst,
    input  wire rx_line,
    output reg  [7:0] rx_data,
    output reg  rx_valid
);

    localparam integer BAUD_DIV = CLOCK_FREQ / BAUD_RATE;
    localparam integer HALF_DIV = BAUD_DIV / 2;

    localparam RX_IDLE  = 2'b00;
    localparam RX_START = 2'b01;
    localparam RX_DATA  = 2'b10;
    localparam RX_STOP  = 2'b11;

    reg [1:0] state;
    reg [12:0] baud_cnt;
    reg [3:0] bit_cnt;
    reg [7:0] shift_reg;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state     <= RX_IDLE;
            baud_cnt  <= 0;
            bit_cnt   <= 0;
            shift_reg <= 0;
            rx_data   <= 0;
            rx_valid  <= 1'b0;
        end else begin
            rx_valid <= 1'b0;

            case (state)

                RX_IDLE: begin
                    baud_cnt <= 0;
                    if (rx_line == 1'b0)   // start bit detected
                        state <= RX_START;
                end

                RX_START: begin
                    if (baud_cnt == HALF_DIV) begin
                        baud_cnt <= 0;
                        bit_cnt  <= 0;
                        state    <= RX_DATA;
                    end else
                        baud_cnt <= baud_cnt + 1;
                end

                RX_DATA: begin
                    if (baud_cnt == BAUD_DIV-1) begin
                        baud_cnt  <= 0;
                        shift_reg <= {rx_line, shift_reg[7:1]};
                        bit_cnt   <= bit_cnt + 1;
                        if (bit_cnt == 7)
                            state <= RX_STOP;
                    end else
                        baud_cnt <= baud_cnt + 1;
                end

                RX_STOP: begin
                    if (baud_cnt == BAUD_DIV-1) begin
                        rx_data  <= shift_reg;
                        rx_valid <= 1'b1;
                        state    <= RX_IDLE;
                        baud_cnt <= 0;
                    end else
                        baud_cnt <= baud_cnt + 1;
                end

            endcase
        end
    end
endmodule





