/* * Name: Aditya Vikram Singh
 * Student ID: SAU/FET/DBM(CSE)/2025/008
 * Experiment 19: RS Latch using NAND gates
 */

module rs_latch_nand(s, r, q, qn);
    input s, r;
    output q, qn;

    assign q = ~(s & qn);
    assign qn = ~(r & q);

endmodule