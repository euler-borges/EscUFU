`ifndef HALFADDER_V
`define HALFADDER_V
`include "../../trabalho1/gand/gand.v"
`include "../../trabalho1/gxor/gxor.v"

module halfadder(
    input ina,
    input inb,
    output sum,
    output carry
);
    gxor xor_gate (ina, inb, sum);      // XOR para a soma
    gand and_gate (ina, inb, carry);    // AND para o carry
endmodule
`endif