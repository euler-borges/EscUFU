`ifndef GAND16_V
`define GAND16_V
// AND 16-bit
module gand16(input wire [15:0] ina, input wire [15:0] inb, output wire [15:0] out);
    
    assign out = ina & inb;

endmodule
`endif