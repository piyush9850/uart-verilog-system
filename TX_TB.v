module TX_TB ;


reg clk;
reg rst;
reg tx_start;
reg [7:0] data_in;
wire tx;

uart_tx one ( .clk(clk) , .rst(rst) , .tx_start(tx_start) , .data_in(data_in), .tx(tx));


always #5 clk = ~clk;

initial begin
    
    data_in = 8'b10110010;

   // Dumpfile for GTKWave / Vivado waveform
        $dumpfile("uart_tx.vcd");

        // Dump all signals
        $dumpvars(0, TX_TB);


$monitor("Time = %0t | rst = %b | tx_start = %b | data_in = %b | tx = %b",
                  $time, rst, tx_start, data_in, tx);


    clk = 0;
    tx_start = 0;
    rst = 1;
    #20; 

    rst  = 0;
    #20 ;

    tx_start = 1;

    #10 ;
    tx_start = 0;

    #500;

    $finish;


end


endmodule