/* * Name: Aditya Vikram Singh
 * Student ID: SAU/FET/DBM(CSE)/2025/008
 * Testbench for Experiment 20 (iv): T Flip-Flop
 */

module t_flip_flop_tb();
    reg t, clk, rst;
    wire q, qn;

    t_flip_flop uut (
        .t(t),
        .clk(clk),
        .rst(rst),
        .q(q),
        .qn(qn)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0; rst = 1; t = 0;
        
        #10 rst = 0;

        $display("Rst T | Q Qn | State");
        $display("------|------|-------");

        t = 0; #10;
        $display(" %b  %b | %b %b  | Hold", rst, t, q, qn);

        t = 1; #10;
        $display(" %b  %b | %b %b  | Toggle", rst, t, q, qn);

        t = 1; #10;
        $display(" %b  %b | %b %b  | Toggle", rst, t, q, qn);

        t = 0; #10;
        $display(" %b  %b | %b %b  | Hold", rst, t, q, qn);

        $finish;
    end

    initial begin
        $dumpfile("t_flip_flop.vcd");
        $dumpvars(0, t_flip_flop_tb);
    end
endmodule