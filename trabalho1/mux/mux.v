// MUX 2:1
module muxg(input wire a, input wire b, input wire sel, output wire y);

    assign y = sel ? b : a;

endmodule