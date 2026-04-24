/* * Name: Aditya Vikram Singh
 * Student ID: SAU/FET/DBM(CSE)/2025/008
 * Experiment 20 (i): SR Flip-Flop
 */

module sr_flip_flop(s, r, clk, rst, q, qn);
    input s, r, clk, rst;
    output reg q;
    output qn;

    assign qn = ~q;

    always @(posedge clk) begin
        if (rst) begin
            q <= 1'b0;
        end else begin
            case ({s, r})
                2'b00: q <= q;
                2'b01: q <= 1'b0;
                2'b10: q <= 1'b1;
                2'b11: q <= 1'bx;
            endcase
        end
    end

endmodule