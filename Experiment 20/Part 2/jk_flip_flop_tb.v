/* * Name: Aditya Vikram Singh
 * Student ID: SAU/FET/DBM(CSE)/2025/008
 * Testbench for Experiment 20 (ii): JK Flip-Flop
 */

module jk_flip_flop_tb();
    reg j, k, clk, rst;
    wire q, qn;

    jk_flip_flop uut (
        .j(j),
        .k(k),
        .clk(clk),
        .rst(rst),
        .q(q),
        .qn(qn)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0; rst = 1; j = 0; k = 0;
        
        #10 rst = 0;

        $display("Rst J K | Q Qn | State");
        $display("--------|------|-------");

        j = 1; k = 0; #10;
        $display(" %b  %b %b | %b %b  | Set", rst, j, k, q, qn);

        j = 0; k = 0; #10;
        $display(" %b  %b %b | %b %b  | Hold", rst, j, k, q, qn);

        j = 0; k = 1; #10;
        $display(" %b  %b %b | %b %b  | Reset", rst, j, k, q, qn);

        j = 1; k = 1; #10;
        $display(" %b  %b %b | %b %b  | Toggle", rst, j, k, q, qn);

        j = 1; k = 1; #10;
        $display(" %b  %b %b | %b %b  | Toggle", rst, j, k, q, qn);

        $finish;
    end

    initial begin
        $dumpfile("jk_flip_flop.vcd");
        $dumpvars(0, jk_flip_flop_tb);
    end
endmodule