// DMUX 8-way
module dmux8way(
    input wire in,
    input wire [2:0] sel,
    output wire a,
    output wire b,
    output wire c,
    output wire d,
    output wire e,
    output wire f,
    output wire g,
    output wire h
);
    assign a = (sel == 3'b000) ? in : 1'b0;
    assign b = (sel == 3'b001) ? in : 1'b0;
    assign c = (sel == 3'b010) ? in : 1'b0;
    assign d = (sel == 3'b011) ? in : 1'b0;
    assign e = (sel == 3'b100) ? in : 1'b0;
    assign f = (sel == 3'b101) ? in : 1'b0;
    assign g = (sel == 3'b110) ? in : 1'b0;
    assign h = (sel == 3'b111) ? in : 1'b0;
endmodule