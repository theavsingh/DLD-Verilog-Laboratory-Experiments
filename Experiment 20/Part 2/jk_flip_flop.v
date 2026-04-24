/* * Name: Aditya Vikram Singh
 * Student ID: SAU/FET/DBM(CSE)/2025/008
 * Experiment 20 (ii): JK Flip-Flop
 */

module jk_flip_flop(j, k, clk, rst, q, qn);
    input j, k, clk, rst;
    output reg q;
    output qn;

    assign qn = ~q;

    always @(posedge clk) begin
        if (rst) begin
            q <= 1'b0;
        end else begin
            q <= (j & ~q) | (~k & q);
        end
    end

endmodule