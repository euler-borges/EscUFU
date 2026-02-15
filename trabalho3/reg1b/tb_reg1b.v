// módulos usados
`include "reg1b.v"

module tb_reg1b;

  // Entradas
  reg clk;
  reg load;
  reg in;

  // Saída
  wire out;

  // Instância da UUT (Unit Under Test)
  reg1b uut (
    .clk(clk),
    .load(load),
    .in(in),
    .out(out)
  );

  // Geração de clock (período = 10ns)
  initial begin
    clk = 0;
    forever #5 clk = ~clk;
  end

  // Estímulos
  initial begin
    $display("Testbench para reg1b (registrador de 1 bit)");
    $dumpfile("signals.vcd");
    $dumpvars(0, tb_reg1b);

    // t=0
    #0  load = 0; in = 0;

    // Testa manter valor
    #10 load = 0; in = 1;   // load=0 → deve ignorar entrada
    #10 load = 0; in = 0;

    // Testa carregar novo valor
    #10 load = 1; in = 1;   // grava 1
    #10 load = 1; in = 0;   // grava 0

    // Testa manter após gravar
    #10 load = 0; in = 1;   // deve manter último valor (0)

    #10 $finish;
  end

  // Monitoramento
  initial begin
    $monitor("t=%03d | clk=%b load=%b in=%b out=%b",
              $time, clk, load, in, out);
  end

endmodule
