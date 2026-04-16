`timescale 1ns / 1ps

module Reaction_game(
    input clk,              // 100 MHz clock
    input btnC,             // Start button
    input btnU,             // Reaction button
    output reg [7:0] led    // LEDs output
);

    // States
    reg [1:0] state = 0;
    // 0 = IDLE
    // 1 = WAIT RANDOM
    // 2 = LED ON (WAIT FOR REACTION)
    // 3 = RESULT

    reg [31:0] counter = 0;
    reg [31:0] delay = 0;
    reg [31:0] reaction_time = 0;

    // simple pseudo-random generator
    reg [15:0] lfsr = 16'hACE1;

    always @(posedge clk) begin
        // LFSR random update
        lfsr <= {lfsr[14:0], lfsr[15] ^ lfsr[13] ^ lfsr[12] ^ lfsr[10]};

        case(state)

        // ================= IDLE =================
        0: begin
            led <= 8'b00000000;
            counter <= 0;
            if (btnC) begin
                delay <= (lfsr % 200_000_000) + 50_000_000; // random delay
                state <= 1;
            end
        end

        // ================= WAIT RANDOM =================
        1: begin
            counter <= counter + 1;
            if (counter >= delay) begin
                counter <= 0;
                led <= 8'b11111111; // turn ON LEDs
                state <= 2;
            end
        end

        // ================= REACTION TIME =================
        2: begin
            counter <= counter + 1;

            // if user presses early (cheating)
            if (btnU && counter < 10_000_000) begin
                led <= 8'b11110000; // cheating indication
                state <= 3;
            end

            // normal reaction
            else if (btnU) begin
                reaction_time <= counter;
                state <= 3;
            end
        end

        // ================= RESULT =================
        3: begin
            // display reaction time on LEDs (simple scaling)
            led <= reaction_time[31:24];

            if (btnC) begin
                state <= 0;
            end
        end

        endcase
    end

endmodule