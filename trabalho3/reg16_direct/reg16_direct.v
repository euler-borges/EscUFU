`ifndef REG16_DIRECT_V
`define REG16_DIRECT_V
// Registrador de 16 bits implementado diretamente
module reg16_direct (
    input  wire        clk,
    input  wire        load,
    input  wire [15:0] in,
    output reg  [15:0] out
);

    // Na borda de subida do clock, se load=1 carrega "in"
    always @(posedge clk) begin
        if (load)
            out <= in;
        // se load=0, out mantém o valor anterior (sem necessidade de "else")
    end

endmodule
`endif
