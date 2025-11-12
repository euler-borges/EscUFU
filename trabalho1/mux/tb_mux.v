// modulos usados
`include "mux.v"

module tb_mux;
  
  // inputs
  reg in_a;
  reg in_b;
  reg sel;
  // outputs
  wire out_y;

  // Instancia da UUT (Unit Under Test)
  mux uut (.ina(in_a), .inb(in_b), .sel(sel), .out(out_y));

  // Como os sinais irao variar durante a simulacao
  initial begin
    $display("Testbench para MUX 2:1");
    $dumpfile("signals.vcd");
    $dumpvars(0,tb_mux);

    # 0 in_a = 0; in_b = 0; sel = 0;
    # 10 in_a = 0; in_b = 1; sel = 0;
    # 10 in_a = 1; in_b = 0; sel = 0;
    # 10 in_a = 1; in_b = 1; sel = 0;
    # 10 in_a = 0; in_b = 0; sel = 1;
    # 10 in_a = 0; in_b = 1; sel = 1;
    # 10 in_a = 1; in_b = 0; sel = 1;
    # 10 in_a = 1; in_b = 1; sel = 1;
    # 10 $finish;
  end

  // Monitora os sinais
  initial begin
    $monitor("t=%03d: \ta=%d,b=%d,y=%d\n",$time,in_a,in_b,out_y);
  end

endmodule
