/* * Name: Aditya Vikram Singh
 * Student ID: SAU/FET/DBM(CSE)/2025/008
 * Experiment 20 (iv): T Flip-Flop
 */

module t_flip_flop(t, clk, rst, q, qn);
    input t, clk, rst;
    output reg q;
    output qn;

    assign qn = ~q;

    always @(posedge clk) begin
        if (rst) begin
            q <= 1'b0;
        end else begin
            q <= t ^ q;
        end
    end

endmodule