// ============================================================
// ROM 32K — Memória de instruções (somente leitura)
// Carrega programa via $readmemb
// ============================================================
module rom32k (
    input  wire [14:0] address,
    output wire [15:0] out
);

    reg [15:0] mem [0:32767];

    assign out = mem[address];

    // Inicializa com zeros
    integer i;
    initial begin
        for (i = 0; i < 32768; i = i + 1)
            mem[i] = 16'h0000;
    end

endmodule
