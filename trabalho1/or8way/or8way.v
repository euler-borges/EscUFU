// OR 8-way
module or8wayg(input wire [7:0] in, output wire out);

    assign out = |in;

endmodule