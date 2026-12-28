`timescale 1ns/1ps

module uart_tx #(parameter CLKS_PER_BIT = 4)(
    input clk, reset, start,
    input [7:0] data_in,
    output reg tx,
    output reg busy,
    output reg done
);

    reg [2:0] state;
    reg [7:0] shift_reg;
    reg [2:0] bit_index;
    reg [3:0] count;

    always @(posedge clk) begin
        if (reset) begin
            state <= 0;
            tx <= 1;
            busy <= 0;
            done <= 0;
            count <= 0;
            bit_index <= 0;
        end else begin
            done <= 0;

            case (state)
                0: begin
                    tx <= 1;
                    busy <= 0;
                    if (start) begin
                        shift_reg <= data_in;
                        tx <= 0;
                        busy <= 1;
                        count <= 0;
                        state <= 1;
                    end
                end

                1: begin
                    if (count == CLKS_PER_BIT-1) begin
                        count <= 0;
                        bit_index <= 0;
                        tx <= shift_reg[0];
                        state <= 2;
                    end else count <= count + 1;
                end

                2: begin
                    if (count == CLKS_PER_BIT-1) begin
                        count <= 0;
                        if (bit_index == 7) begin
                            tx <= 1;
                            state <= 3;
                        end else begin
                            shift_reg <= shift_reg >> 1;
                            bit_index <= bit_index + 1;
                            tx <= shift_reg[1];
                        end
                    end else count <= count + 1;
                end

                3: begin
                    if (count == CLKS_PER_BIT-1) begin
                        count <= 0;
                        busy <= 0;
                        done <= 1;
                        state <= 0;
                    end else count <= count + 1;
                end
            endcase
        end
    end
endmodule


module uart_rx #(parameter CLKS_PER_BIT = 4)(
    input clk, reset, rx,
    output reg [7:0] data_out,
    output reg done
);

    reg [2:0] state;
    reg [3:0] count;
    reg [2:0] bit_index;

    always @(posedge clk) begin
        if (reset) begin
            state <= 0;
            count <= 0;
            bit_index <= 0;
            data_out <= 0;
            done <= 0;
        end else begin
            done <= 0;

            case (state)
                0: begin
                    if (rx == 0) begin
                        count <= 0;
                        state <= 1;
                    end
                end

                1: begin
                    if (count == (CLKS_PER_BIT/2)-1) begin
                        count <= 0;
                        if (rx == 0) begin
                            bit_index <= 0;
                            state <= 2;
                        end else state <= 0;
                    end else count <= count + 1;
                end

                2: begin
                    if (count == CLKS_PER_BIT-1) begin
                        count <= 0;
                        data_out[bit_index] <= rx;
                        if (bit_index == 7)
                            state <= 3;
                        else
                            bit_index <= bit_index + 1;
                    end else count <= count + 1;
                end

                3: begin
                    if (count == CLKS_PER_BIT-1) begin
                        count <= 0;
                        done <= 1;
                        state <= 0;
                    end else count <= count + 1;
                end
            endcase
        end
    end
endmodule


module uart_top(
    input clk, reset, tx_start,
    input [7:0] data_in,
    output tx,
    output [7:0] rx_data,
    output tx_busy, tx_done, rx_done
);

    uart_tx TX(
        .clk(clk), .reset(reset), .start(tx_start),
        .data_in(data_in), .tx(tx),
        .busy(tx_busy), .done(tx_done)
    );

    uart_rx RX(
        .clk(clk), .reset(reset), .rx(tx),
        .data_out(rx_data), .done(rx_done)
    );

endmodule
