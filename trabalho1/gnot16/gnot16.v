// NOT 16-bit
module gnot16(input wire [15:0] a, output wire [15:0] y);

    assign y = ~a;

endmodule