/* * Name: Aditya Vikram Singh
 * Student ID: SAU/FET/DBM(CSE)/2025/008
 * Testbench for Experiment 20 (iii): D Flip-Flop
 */

module d_flip_flop_tb();
    reg d, clk, rst;
    wire q, qn;

    d_flip_flop uut (
        .d(d),
        .clk(clk),
        .rst(rst),
        .q(q),
        .qn(qn)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0; rst = 1; d = 0;
        
        #10 rst = 0;

        $display("Rst D | Q Qn | State");
        $display("------|------|-------");

        d = 1; #10;
        $display(" %b  %b | %b %b  | Data 1", rst, d, q, qn);

        d = 0; #10;
        $display(" %b  %b | %b %b  | Data 0", rst, d, q, qn);

        d = 1; #3;
        d = 0; #7;
        $display(" %b  %b | %b %b  | Capture", rst, d, q, qn);

        $finish;
    end

    initial begin
        $dumpfile("d_flip_flop.vcd");
        $dumpvars(0, d_flip_flop_tb);
    end
endmodule