/* * Name: Aditya Vikram Singh
 * Student ID: SAU/FET/DBM(CSE)/2025/008
 * Testbench for Experiment 13: Demultiplexer (1*8)
 */

module demux_1x8_tb();
    reg in, en;
    reg [2:0] sel;
    wire [7:0] out;

    demux_1x8 uut (
        .in(in),
        .en(en),
        .sel(sel),
        .out(out)
    );

    initial begin
        in = 1; en = 1;
        sel = 3'b000; #10; $display("%b  %b  %b | %b", in, en, sel, out);
        sel = 3'b001; #10; $display("%b  %b  %b | %b", in, en, sel, out);
        sel = 3'b010; #10; $display("%b  %b  %b | %b", in, en, sel, out);
        sel = 3'b011; #10; $display("%b  %b  %b | %b", in, en, sel, out);
        sel = 3'b100; #10; $display("%b  %b  %b | %b", in, en, sel, out);
        sel = 3'b101; #10; $display("%b  %b  %b | %b", in, en, sel, out);
        sel = 3'b110; #10; $display("%b  %b  %b | %b", in, en, sel, out);
        sel = 3'b111; #10; $display("%b  %b  %b | %b", in, en, sel, out);
        
        en = 0; #10; $display("%b  %b  %b | %b (Disabled Check)", in, en, sel, out);
        
        en = 1; in = 0; #10; $display("%b  %b  %b | %b (Data 0 Check)", in, en, sel, out);

        $finish;
    end

    initial begin
        $dumpfile("demux_1x8.vcd");
        $dumpvars(0, demux_1x8_tb);
    end
endmodule