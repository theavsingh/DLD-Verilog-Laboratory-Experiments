/* * Name: Aditya Vikram Singh
 * Student ID: SAU/FET/DBM(CSE)/2025/008
 * Experiment 20 (v): Master-Slave D Flip-Flop
 */

module master_slave_dff(d, clk, rst, q, qn);
    input d, clk, rst;
    output q, qn;

    wire mq;

    d_latch master(d, ~clk, rst, mq);

    d_latch slave(mq, clk, rst, q);

    assign qn = ~q;

endmodule


module d_latch(d, en, rst, q);
    input d, en, rst;
    output reg q;

    always @(*) begin
        if (rst)
            q = 1'b0;
        else if (en)
            q = d;
    end
endmodule