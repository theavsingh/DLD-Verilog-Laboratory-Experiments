/* * Name: Aditya Vikram Singh
 * Student ID: SAU/FET/DBM(CSE)/2025/008
 * Experiment 20 (iii): D Flip-Flop
 */

module d_flip_flop(d, clk, rst, q, qn);
    input d, clk, rst;
    output reg q;
    output qn;

    assign qn = ~q;

    always @(posedge clk) begin
        if (rst) begin
            q <= 1'b0;
        end else begin
            q <= d;
        end
    end

endmodule