`include "reg16_direct.v"

module tb_reg16_direct;

    // Entradas
    reg        clk;
    reg        load;
    reg [15:0] in;

    // Saída
    wire [15:0] out;

    // Instância da UUT
    reg16_direct uut (
        .clk (clk),
        .load(load),
        .in  (in),
        .out (out)
    );

    // Geração de clock (período 10 time units)
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Estímulos
    initial begin
        $display("Testbench para reg16_direct (registrador único de 16 bits)");
        $dumpfile("signals.vcd");
        $dumpvars(0, tb_reg16_direct);

        // t=0
        #0  load = 0; in = 16'h0000;

        // Mesmo padrão de testes do estrutural
        #7  load = 1; in = 16'h1234;  // carrega 0x1234
        #10 load = 0; in = 16'hABCD;  // mantém 0x1234
        #10 load = 1; in = 16'hFFFF;  // carrega 0xFFFF
        #10 load = 0; in = 16'h0000;  // mantém 0xFFFF
        #10 load = 1; in = 16'h00F0;  // carrega 0x00F0
        #10 load = 0; in = 16'hAAAA;  // mantém 0x00F0

        #10 $finish;
    end

    // Monitoramento
    initial begin
        $monitor("t=%03d | clk=%b load=%b in=%h out=%h",
                 $time, clk, load, in, out);
    end

endmodule
