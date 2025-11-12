// MUX 8-way 16-bit
module mux8way16(
    input wire [15:0] ina,
    input wire [15:0] inb,
    input wire [15:0] inc,
    input wire [15:0] ind,
    input wire [15:0] ine,
    input wire [15:0] inf,
    input wire [15:0] ing,
    input wire [15:0] inh,
    input wire [2:0] sel,
    output wire [15:0] out
);
    assign out = (sel == 3'b000) ? ina :
                 (sel == 3'b001) ? inb :
                 (sel == 3'b010) ? inc :
                 (sel == 3'b011) ? ind :
                 (sel == 3'b100) ? ine :
                 (sel == 3'b101) ? inf :
                 (sel == 3'b110) ? ing : inh;
endmodule