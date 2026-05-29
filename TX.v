module uart_tx (
    input clk,
    input rst,
    input tx_start,
    input [7:0] data_in,
    output reg tx
);

  (* mark_debug = "true" *) reg load;
(* mark_debug = "true" *) reg shift_enable;

(* mark_debug = "true" *) reg [1:0] S;
(* mark_debug = "true" *) reg [2:0] bit_counter;

    wire baud_tick;
    wire serial_out;

    parameter IDLE  = 2'b00,
              START = 2'b01,
              DATA  = 2'b10,
              STOP  = 2'b11;

  

    // Baud Generator
    baud_rate one (
        .clk(clk),
        .rst(rst),
        .baud_tick(baud_tick)
    );

    // PISO Shift Register
    PISO two (
        .clk(clk),
        .rst(rst),
        .load(load),
        .shift_enable(shift_enable),
        .data_in(data_in),
        .serial_out(serial_out)
    );

    // UART TX FSM
    always @(posedge clk) begin

        if (rst) begin

            tx            <= 1;
            S             <= IDLE;
            bit_counter   <= 0;
            load          <= 0;
            shift_enable  <= 0;

        end

        else begin

            // Default pulse signals
            load         <= 0;
            shift_enable <= 0;

            case (S)

                // =========================
                // IDLE STATE
                // =========================
                IDLE : begin

                    tx <= 1;

                    if (tx_start) begin

                        load        <= 1;
                        bit_counter <= 0;
                        S           <= START;

                    end

                end

                // =========================
                // START STATE
                // =========================
                START : begin

                    tx <= 0;

                    if (baud_tick) begin
                        S <= DATA;
                    end

                end

                // =========================
                // DATA STATE
                // =========================
                DATA : begin

                    tx <= serial_out;

                    if (baud_tick) begin

                        shift_enable <= 1;

                        if (bit_counter == 3'b111) begin

                            bit_counter <= 0;
                            S           <= STOP;

                        end

                        else begin

                            bit_counter <= bit_counter + 1;

                        end

                    end

                end

                // =========================
                // STOP STATE
                // =========================
                STOP : begin

                    tx <= 1;

                    if (baud_tick) begin
                        S <= IDLE;
                    end

                end

                default : begin

                    tx            <= 1;
                    S             <= IDLE;
                    bit_counter   <= 0;
                    load          <= 0;
                    shift_enable  <= 0;

                end

            endcase

        end

    end

endmodule