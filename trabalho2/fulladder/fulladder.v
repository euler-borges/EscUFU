`ifndef FULLADDER_V
`define FULLADDER_V
`include "../../trabalho2/halfadder/halfadder.v"

module fulladder(
    input ina,
    input inb,
    input carry_in,
    output sum,
    output carry_out
);
    wire sum1, carry1, carry2;
    
    // Primeiro half adder
    halfadder ha1(.ina(ina), .inb(inb), .sum(sum1), .carry(carry1));
    
    // Segundo half adder
    halfadder ha2(.ina(sum1), .inb(carry_in), .sum(sum), .carry(carry2));
    
    // Carry out é o OR dos dois carries
    assign carry_out = carry1 | carry2;
endmodule
`endif