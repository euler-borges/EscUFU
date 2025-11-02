// NOT 16-bit
module not16g(input wire [15:0] a, output wire [15:0] y);

    assign y = ~a;

endmodule