`include "reg16_struct.v"

module tb_reg16_struct;

    // Entradas
    reg        clk;
    reg        load;
    reg [15:0] in;

    // Saída
    wire [15:0] out;

    // Instância da UUT
    reg16_struct uut (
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
        $display("Testbench para reg16_struct (16 x reg1b)");
        $dumpfile("signals.vcd");
        $dumpvars(0, tb_reg16_struct);

        // t=0
        #0  load = 0; in = 16'h0000;

        // Ainda não carrega nada (load=0)
        #7  load = 1; in = 16'h1234;  // deve carregar 0x1234 na próxima borda de clk
        #10 load = 0; in = 16'hABCD;  // load=0, deve manter 0x1234
        #10 load = 1; in = 16'hFFFF;  // deve carregar 0xFFFF
        #10 load = 0; in = 16'h0000;  // load=0, deve manter 0xFFFF
        #10 load = 1; in = 16'h00F0;  // deve carregar 0x00F0
        #10 load = 0; in = 16'hAAAA;  // load=0, mantém 0x00F0

        #10 $finish;
    end

    // Monitoramento
    initial begin
        $monitor("t=%03d | clk=%b load=%b in=%h out=%h",
                 $time, clk, load, in, out);
    end

endmodule
