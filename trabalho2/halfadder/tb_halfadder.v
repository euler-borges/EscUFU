// modulos usados
`include "halfadder.v"

module tb_halfadder;
  
  // inputs
  reg in_a;
  reg in_b;
  // outputs
  wire out_s;
  wire out_c;

  // Instancia da UUT (Unit Under Test)
  halfadder uut (.ina(in_a), .inb(in_b), .sum(out_s), .carry(out_c));

  // Como os sinais irao variar durante a simulacao
  initial begin
    $display("Testbench para gate halfadder");
    $dumpfile("signals.vcd");
    $dumpvars(0,tb_halfadder);

    # 0 in_a = 0; in_b = 0;
    # 10 in_a = 0; in_b = 1;
    # 10 in_a = 1; in_b = 0;
    # 10 in_a = 1; in_b = 1;
    # 10 $finish;
  end

  // Monitora os sinais
  initial begin
    $monitor("t=%03d: \ta=%d,b=%d,sum=%d,carry=%d\n",$time,in_a,in_b,out_s,out_c);
  end

endmodule
