`ifndef GNOT16_V
`define GNOT16_V
// NOT 16-bit
module gnot16(input wire [15:0] ina, output wire [15:0] out);

    assign out = ~ina;

endmodule
`endif