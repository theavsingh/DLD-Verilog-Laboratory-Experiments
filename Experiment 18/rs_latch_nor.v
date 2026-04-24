/* * Name: Aditya Vikram Singh
 * Student ID: SAU/FET/DBM(CSE)/2025/008
 * Experiment 18: RS Latch using NOR gates
 */

module rs_latch_nor(s, r, q, qn);
    input s, r;
    output q, qn;

    assign q = ~(r | qn);
    assign qn = ~(s | q);

endmodule