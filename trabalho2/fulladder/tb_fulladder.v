// modulos usados
`include "fulladder.v"

module tb_fulladder;
  
  // inputs
  reg in_a;
  reg in_b;
  reg in_carry_in;
  // outputs
  wire out_sum;
  wire out_carry_out;

  // Instancia da UUT (Unit Under Test)
  fulladder uut (.ina(in_a), .inb(in_b), .carry_in(in_carry_in), .sum(out_sum), .carry_out(out_carry_out));
  // Como os sinais irao variar durante a simulacao
  initial begin
    $display("Testbench para gate fulladder");
    $dumpfile("signals.vcd");
    $dumpvars(0,tb_fulladder);

    # 0 in_a = 0; in_b = 0; in_carry_in = 0;
    # 10 in_a = 0; in_b = 0; in_carry_in = 1;
    # 10 in_a = 0; in_b = 1; in_carry_in = 0;
    # 10 in_a = 0; in_b = 1; in_carry_in = 1;
    # 10 in_a = 1; in_b = 0; in_carry_in = 0;
    # 10 in_a = 1; in_b = 0; in_carry_in = 1;
    # 10 in_a = 1; in_b = 1; in_carry_in = 0;
    # 10 in_a = 1; in_b = 1; in_carry_in = 1;
    # 10 $finish;
  end

  // Monitora os sinais
  initial begin
    $monitor("t=%03d: \ta=%d,b=%d,carry_in=%d,sum=%d,carry_out=%d\n",$time,in_a,in_b,in_carry_in,out_sum,out_carry_out);
  end

endmodule
