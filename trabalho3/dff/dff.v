// Flip-flop tipo D com reset assíncrono ativo em nível alto
module dff (
    input  wire clk,   // Sinal de clock
    input  wire rst,   // Reset assíncrono (ativo em nível alto)
    input  wire d,     // Entrada de dados
    output reg  q,      // Saída armazenada
    output wire qn     // Saída invertida
);

    assign qn = ~q; // Saída invertida
    // Sempre que houver borda de subida em clk ou mudança em rst
    always @(posedge clk) begin
        if (rst) begin
            // Quando reset = 1, força a saída para 0
            q <= 1'b0;
        end else begin
            // Na borda de subida do clock, armazena o valor de D em Q
            q <= d;
        end
    end

endmodule
