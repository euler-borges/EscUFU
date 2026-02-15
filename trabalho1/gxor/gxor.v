`ifndef GXOR_V
`define GXOR_V
// XOR gate
module gxor(input wire ina, input wire inb, output wire out);

    assign out = ina ^ inb;

endmodule
`endif