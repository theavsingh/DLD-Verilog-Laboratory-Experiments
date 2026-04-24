/* * Name: Aditya Vikram Singh
 * Student ID: SAU/FET/DBM(CSE)/2025/008
 * Experiment 20 (vi): D Latch
 */

module d_latch(d, en, rst, q, qn);
    input d, en, rst;
    output reg q;
    output qn;

    assign qn = ~q;

    always @(*) begin
        if (rst) begin
            q = 1'b0;
        end else if (en) begin
            q = d;
        end
    end

endmodule