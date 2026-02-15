`ifndef MUX16_V
`define MUX16_V
// MUX 16-bit
module mux16(input wire [15:0] ina, input wire [15:0] inb, input wire sel, output wire [15:0] out);

    assign out = sel ? inb : ina;

endmodule
`endif