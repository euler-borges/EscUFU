`ifndef ADD16_V
`define ADD16_V
`include "../../trabalho2/fulladder/fulladder.v"

module add16(
    input [15:0] ina,
    input [15:0] inb,
    output [15:0] out
);
    wire [15:0] carry;
    
    // Bit 0 - sem carry de entrada
    fulladder fa0(.ina(ina[0]), .inb(inb[0]), .carry_in(1'b0), 
                  .sum(out[0]), .carry_out(carry[0]));
    
    // Bits 1-15 - com propagação de carry
    genvar i;
    generate
        for (i = 1; i < 16; i = i + 1) begin : adder_chain
            fulladder fa(.ina(ina[i]), .inb(inb[i]), .carry_in(carry[i-1]),
                        .sum(out[i]), .carry_out(carry[i]));
        end
    endgenerate
endmodule
`endif