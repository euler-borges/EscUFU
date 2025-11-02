// DMUX 4-way
module dmux4way(
    input wire in,
    input wire [1:0] sel,
    output wire a,
    output wire b,
    output wire c,
    output wire d
);
    assign a = (sel == 2'b00) ? in : 1'b0;
    assign b = (sel == 2'b01) ? in : 1'b0;
    assign c = (sel == 2'b10) ? in : 1'b0;
    assign d = (sel == 2'b11) ? in : 1'b0;
endmodule