// MUX 4-way 16-bit
module mux4way16(
    input wire [15:0] ina,
    input wire [15:0] inb,
    input wire [15:0] inc,
    input wire [15:0] ind,
    input wire [1:0] sel,
    output wire [15:0] out
);
    assign out = (sel == 2'b00) ? ina :
                 (sel == 2'b01) ? inb :
                 (sel == 2'b10) ? inc : ind;
endmodule