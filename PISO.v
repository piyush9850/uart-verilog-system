module PISO (
    input clk,
    input load,
    input rst,
    input shift_enable,
    input [7:0] data_in,
    output wire  serial_out
);

reg [7:0] shift_reg;

assign serial_out = shift_reg[0] ;


always @(posedge clk) begin
    
    if(rst)
    begin
       shift_reg <= 0; 
    end
    else if(load)
    begin
        
        shift_reg <= data_in;
    end
    else  if(shift_enable)
    begin
        shift_reg <= shift_reg >> 1;
    end


end
    
endmodule