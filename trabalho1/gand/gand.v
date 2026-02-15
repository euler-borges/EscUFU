`ifndef GAND_V
`define GAND_V
module gand(input wire ina, input wire inb,output wire out);

    assign out = ina & inb;

endmodule
`endif