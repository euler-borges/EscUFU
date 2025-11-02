// DMUX 1:2
module dmuxg(input wire in, input wire sel, output wire a, output wire b);

    assign a = sel ? 1'b0 : in;
    assign b = sel ? in : 1'b0;

endmodule