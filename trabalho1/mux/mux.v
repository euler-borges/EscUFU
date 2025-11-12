// MUX 2:1
module mux(input wire ina, input wire inb, input wire sel, output wire out);

    assign out = sel ? inb : ina;

endmodule