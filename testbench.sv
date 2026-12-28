`timescale 1ns/1ps

module uart_top_tb;

    reg clk, reset, tx_start;
    reg [7:0] data_in;

    wire tx;
    wire [7:0] rx_data;
    wire tx_busy, tx_done, rx_done;

    uart_top uut (
        .clk(clk),
        .reset(reset),
        .tx_start(tx_start),
        .data_in(data_in),
        .tx(tx),
        .rx_data(rx_data),
        .tx_busy(tx_busy),
        .tx_done(tx_done),
        .rx_done(rx_done)
    );

    always #5 clk = ~clk;

    initial begin
        $dumpfile("uart_top.vcd");
        $dumpvars(0, uart_top_tb);

        clk = 0;
        reset = 1;
        tx_start = 0;
        data_in = 8'b10100101;

        #20;
        reset = 0;

        #20;
        tx_start = 1;

        #10;
        tx_start = 0;

        wait(rx_done == 1);
        #1;

        $display("UART Integration Completed");
        $display("Transmitted Data = %b", data_in);
        $display("Received Data = %b", rx_data);

        if (rx_data == data_in)
            $display("INTEGRATION TEST PASSED");
        else
            $display("INTEGRATION TEST FAILED");

        #10;
        $finish;
    end

    initial begin
        #20000;
        $display("TIMEOUT: Receiver did not complete");
        $finish;
    end

endmodule
