`include "../add16/add16.v"

module inc16(
    input [15:0] ina,
    output [15:0] out
);
    wire [15:0] carry;
    
    // Bit 0 - sem carry de entrada
    add16 adder(.ina(ina), .inb(16'b0000000000000001), .out(out));
    
endmodule