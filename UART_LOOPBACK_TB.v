module UART_LOOPBBACK_TB;

    reg clk;
    reg rst;
    reg tx_start;

    reg [7:0] data_in;

    wire [7:0] data_out;
    wire       rx_done;

    wire uart_wire;

    uart_tx one (
        .clk(clk),
        .rst(rst),
        .tx_start(tx_start),
        .data_in(data_in),
        .tx(uart_wire)
    );

    RX two (
        .clk(clk),
        .rst(rst),
        .rx(uart_wire),
        .data_out(data_out),
        .rx_done(rx_done)
    );

    always #5 clk = ~clk;

    initial begin

        $dumpfile("uart_loopback.vcd");
        $dumpvars(0, UART_LOOPBBACK_TB);

        clk      = 0;
        rst      = 1;
        tx_start = 0;

        data_in  = 8'b10110010;

        #20;
        rst = 0;

        #20;
        tx_start = 1;

        #10;
        tx_start = 0;

        #1000;

        $finish;

    end

    always @(posedge clk) begin

        if (rx_done) begin

            $display("--------------------------------");
            $display("TX Data = %b", data_in);
            $display("RX Data = %b", data_out);

            if (data_in == data_out)
                $display("PASS");
            else
                $display("FAIL");

            $display("--------------------------------");

        end

    end

endmodule