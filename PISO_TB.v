module TB;

reg clk = 0;
reg load;
reg rst;
reg [7:0] data_in ; 


wire  serial_out ;

PISO one (clk,load,rst,data_in,serial_out);

always #5 clk = ~clk;

initial begin

    data_in = 8'b01000101;
    $monitor("Time =%0t | load = %b | data_in = %b | serial_out = %b", $time,load,data_in,serial_out);

    rst = 1;
    #20;
    rst = 0; load = 1;
    #20 ;
    rst = 0; load = 0;
    #500 ;
    $finish;
end


endmodule