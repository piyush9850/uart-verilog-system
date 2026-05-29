module baud_rate (
    input clk,
    input rst,
    output reg baud_tick,
    output reg sample_tick
);
    
reg[13:0] counter;


always@(posedge clk)
begin
    baud_tick <= 0;
     sample_tick <=0;
    if(rst)
    begin
        counter <= 0;
    end
   else if(counter == 4)
   begin
    sample_tick <= 1;
    counter <= counter + 1;
   end

   else if(counter == 8)
    begin
        counter <= 0; 
        baud_tick <= 1;
    end

    else begin
    counter <= counter + 1;
    end



end

endmodule