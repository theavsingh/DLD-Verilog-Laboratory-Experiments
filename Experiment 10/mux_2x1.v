/* * Name: Aditya Vikram Singh
 * Student ID: SAU/FET/DBM(CSE)/2025/008
 * Experiment 10: Multiplexer (2*1)
 */

module mux_2x1(a, b, s, out);
    input a, b, s;
    output out;

    assign out = ((~s) & a) | (s & b); 

endmodule