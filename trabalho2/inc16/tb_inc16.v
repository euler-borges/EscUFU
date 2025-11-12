// modulos usados
`include "inc16.v"

module tb_inc16;
  
  // inputs
  reg [15:0] in_a;
  // outputs
  wire [15:0] out_sum;

  // Instancia da UUT (Unit Under Test)
  inc16 uut (.ina(in_a), .out(out_sum));
  // Como os sinais irao variar durante a simulacao
  initial begin
    $display("Testbench para gate inc16");
    $dumpfile("signals.vcd");
    $dumpvars(0,tb_inc16);

    # 0 in_a = 16'h0;
    # 10 in_a = 16'hFFFF;
    # 10 in_a = 16'h0002;
    # 10 in_a = 16'hFFFE;
    # 10 $finish;
  end

  // Monitora os sinais
  initial begin
    $monitor("t=%03d: \ta=%h,sum=%h\n",$time,in_a,out_sum);
  end

endmodule
