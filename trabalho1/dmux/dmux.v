// DMUX 1:2
module dmux(input wire in, input wire sel, output wire ina, output wire inb);

    assign ina = sel ? 1'b0 : in;
    assign inb = sel ? in : 1'b0;

endmodule