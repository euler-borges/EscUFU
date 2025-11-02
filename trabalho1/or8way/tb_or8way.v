// modulos usados
`include "or8way.v"

module tb_or8way;
  
  // inputs
  reg [7:0] in_a;
  // outputs
  wire out_y;

  // Instancia da UUT (Unit Under Test)
  or8wayg uut (.in(in_a), .out(out_y));

  // Como os sinais irao variar durante a simulacao
  initial begin
    $display("Testbench para gate or8way");
    $dumpfile("signals.vcd");
    $dumpvars(0,tb_or8way);

    # 0 in_a = 8'h00; 
    # 10 in_a = 8'hFF;
    # 10 in_a = 8'hAA;
    # 10 in_a = 8'h01;
    # 10 $finish;
  end

  // Monitora os sinais
  initial begin
    $monitor("t=%03d: \ta=%d,y=%d\n",$time,in_a,out_y);
  end

endmodule
