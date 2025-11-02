// modulos usados
`include "mux16.v"

module tb_mux16;
  
  // inputs
  reg [15:0] in_a;
  reg [15:0] in_b;
  reg sel;
  // outputs
  wire [15:0] out_y;

  // Instancia da UUT (Unit Under Test)
  mux16g uut (.a(in_a), .b(in_b), .sel(sel), .y(out_y));

  // Como os sinais irao variar durante a simulacao
  initial begin
    $display("Testbench para mux16 2:1");
    $dumpfile("signals.vcd");
    $dumpvars(0,tb_mux16);

    # 0 in_a = 16'h0000; in_b = 16'h0000; sel = 0;
    # 10 in_a = 16'h0000; in_b = 16'h0001; sel = 0;
    # 10 in_a = 16'h0001; in_b = 16'h0000; sel = 0;
    # 10 in_a = 16'h0011; in_b = 16'h0001; sel = 0;
    # 10 in_a = 16'h0000; in_b = 16'h0000; sel = 1;
    # 10 in_a = 16'h0000; in_b = 16'h0011; sel = 1;
    # 10 $finish;
  end

  // Monitora os sinais
  initial begin
    $monitor("t=%03d: \ta=%d,b=%d,y=%d\n",$time,in_a,in_b,out_y);
  end

endmodule
