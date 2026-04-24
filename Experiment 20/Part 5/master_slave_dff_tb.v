/* * Name: Aditya Vikram Singh
 * Student ID: SAU/FET/DBM(CSE)/2025/008
 * Testbench for Experiment 20 (v): Master-Slave D Flip-Flop
 */

module master_slave_dff_tb();
    reg d, clk, rst;
    wire q, qn;

    master_slave_dff uut (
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
        $display(" %b  %b | %b %b  | Data 1 Captured", rst, d, q, qn);

        d = 0; #10;
        $display(" %b  %b | %b %b  | Data 0 Captured", rst, d, q, qn);

        d = 1; #3;
        $display(" %b  %b | %b %b  | Pre-Edge (No Change)", rst, d, q, qn);
        #7;
        $display(" %b  %b | %b %b  | Post-Edge (Updated)", rst, d, q, qn);

        $finish;
    end

    initial begin
        $dumpfile("master_slave_dff.vcd");
        $dumpvars(0, master_slave_dff_tb);
    end
endmodule