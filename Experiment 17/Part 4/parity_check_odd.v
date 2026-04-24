/* * Name: Aditya Vikram Singh
 * Student ID: SAU/FET/DBM(CSE)/2025/008
 * Experiment 17 (iv): Odd Parity Checker
 */

module parity_check_odd(in, p, error);
    input [3:0] in;
    input p;
    output error;

    assign error = ~(in[3] ^ in[2] ^ in[1] ^ in[0]) ^ p; 

endmodule