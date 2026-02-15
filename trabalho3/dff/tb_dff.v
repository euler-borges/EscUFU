// módulos usados
`include "dff.v"

module tb_dff;

  // inputs
  reg clk;
  reg rst;
  reg d;
  // outputs
  wire q;

  wire qn;

  // Instancia da UUT (Unit Under Test)
  dff uut (.clk(clk), .rst(rst), .d(d), .q(q), .qn(qn));

  // Geração do clock
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // clock de 10 ns
  end

  // Estímulos
  initial begin
    $display("Testbench para flip-flop tipo D");
    $dumpfile("signals.vcd");
    $dumpvars(0, tb_dff);

    // tempo inicial
    #0  rst = 1; d = 0;      // aplica reset
    #10 rst = 0; d = 1;      // desativa reset, D=1
    #10 d = 0;               // muda D
    #10 d = 1;               // muda D novamente
    #10 rst = 1;             // novo reset
    #10 rst = 0; d = 0;      // libera reset
    #10 $finish;
  end

  // Monitoramento
  initial begin
    $monitor("t=%03d: clk=%b, rst=%b, d=%b, q=%b, qn=%b",$time, clk, rst, d, q, qn);
  end

endmodule
