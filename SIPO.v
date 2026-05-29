module SIPO(
    input clk,
    input rst,
    input serial_in,
    input sample_en,
    output reg [7:0] data_out
);
always @(posedge clk) begin
    
    if(rst)
    begin
        data_out <= 0;
    end
    else if(sample_en)
    begin
        data_out <= {serial_in,data_out[7:1]};
       
    end

end

endmodule