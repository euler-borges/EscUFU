// DMUX 4-way
module dmux4way(
    input wire in,
    input wire [1:0] sel,
    output wire outa,
    output wire outb,
    output wire outc,
    output wire outd
);
    assign outa = (sel == 2'b00) ? in : 1'b0;
    assign outb = (sel == 2'b01) ? in : 1'b0;
    assign outc = (sel == 2'b10) ? in : 1'b0;
    assign outd = (sel == 2'b11) ? in : 1'b0;
endmodule