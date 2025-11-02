// modulos usados
`include "dmux.v"

module tb_dmux;
  
  // inputs
  reg in_a;
  reg sel;
  // outputs
  wire out_y;
  wire out_z;

  // Instancia da UUT (Unit Under Test)
  dmuxg uut (.in(in_a), .sel(sel), .a(out_y), .b(out_z));

  // Como os sinais irao variar durante a simulacao
  initial begin
    $display("Testbench para dmux 1:2");
    $dumpfile("signals.vcd");
    $dumpvars(0,tb_dmux);

    # 0 in_a = 0; sel = 0;
    # 10 in_a = 0; sel = 1;
    # 10 in_a = 1; sel = 0;
    # 10 in_a = 1; sel = 1;
    # 10 $finish;
  end

  // Monitora os sinais
  initial begin
    $monitor("t=%03d: \ta=%d,b=%d\n",$time,out_y,out_z);
  end

endmodule
