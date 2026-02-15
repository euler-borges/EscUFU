`ifndef GOR_V
`define GOR_V
// OR gate
module gor(input wire ina, input wire inb, output wire out);

    assign out = ina | inb;

endmodule
`endif