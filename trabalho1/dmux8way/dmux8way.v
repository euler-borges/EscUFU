// DMUX 8-way
module dmux8way(
    input wire in,
    input wire [2:0] sel,
    output wire outa,
    output wire outb,
    output wire outc,
    output wire outd,
    output wire oute,
    output wire outf,
    output wire outg,
    output wire outh
);
    assign outa = (sel == 3'b000) ? in : 1'b0;
    assign outb = (sel == 3'b001) ? in : 1'b0;
    assign outc = (sel == 3'b010) ? in : 1'b0;
    assign outd = (sel == 3'b011) ? in : 1'b0;
    assign oute = (sel == 3'b100) ? in : 1'b0;
    assign outf = (sel == 3'b101) ? in : 1'b0;
    assign outg = (sel == 3'b110) ? in : 1'b0;
    assign outh = (sel == 3'b111) ? in : 1'b0;
endmodule