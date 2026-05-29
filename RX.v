module RX(
    input rst,
    input clk,
    input rx,
    output  [7:0] data_out,
    output reg  rx_done
);

wire sample_tick;

wire baud_tick;



 baud_rate  one(.clk(clk), .rst(rst), .baud_tick(baud_tick) , .sample_tick(sample_tick));

 SIPO two (.clk(clk), .rst(rst), .serial_in(rx), .sample_en(sample_en), .data_out(data_out));


parameter IDLE = 2'b00, START = 2'b01, DATA = 2'b10, STOP = 2'b11;
(* mark_debug = "true" *) reg sample_en;

(* mark_debug = "true" *) reg [1:0] S;
(* mark_debug = "true" *) reg [2:0] bit_counter;

always@(posedge clk)
begin
    
    if(rst)
    begin
       
        S <= IDLE;
        sample_en <= 0;
        bit_counter <= 0;
rx_done <= 0;
        
       
    end

    else
    begin
        
        sample_en <= 0;
        
        rx_done <= 0;

        case(S)

        IDLE : begin
            if(rx == 0)
            begin
                S <=  START;
                bit_counter <= 0;
            end

        end

        START : begin
                        
            if(sample_tick)
            begin
                if(rx == 0)
                begin
                 S <= DATA;   
                end
                 else
            begin
                S <= IDLE;
            end
            end
           

        end


        DATA : begin
            
            if(sample_tick)
            begin
                sample_en <= 1;

                    if(bit_counter == 3'b111)
                    begin
                        bit_counter <= 0;
                        S <= STOP;
                    end
                    else
                    begin
                        bit_counter <= bit_counter +1;
                    end
            end

        end


        STOP : begin
            
            if(sample_tick)
            begin
                if(rx == 1)
                begin
                rx_done <= 1;
                S <= IDLE;
                end
                else
                S <= IDLE;
            end

        end

        endcase
    end
end    
endmodule