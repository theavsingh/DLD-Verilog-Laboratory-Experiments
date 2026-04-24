/* * Name: Aditya Vikram Singh
 * Student ID: SAU/FET/DBM(CSE)/2025/008
 * Experiment 16: 4-Bit Magnitude Comparator
 */

module comparator_4bit(a, b, greater, lesser, equal);
    input [3:0] a, b;
    output greater, lesser, equal;

    assign greater = (a > b);
    assign lesser  = (a < b);
    assign equal   = (a == b);

endmodule