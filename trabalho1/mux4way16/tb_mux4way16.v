// modulos usados
`include "mux4way16.v"

module tb_mux4way16;
  
  // inputs
  reg [15:0] in_a;
  reg [15:0] in_b;
  reg [15:0] in_c;
  reg [15:0] in_d;
  reg [1:0] sel;
  // outputs
  wire [15:0] out_y;

  // Instancia da UUT (Unit Under Test)
  mux4way16 uut (.a(in_a), .b(in_b), .c(in_c), .d(in_d), .sel(sel), .out(out_y));

  // Como os sinais irao variar durante a simulacao
  initial begin
    $display("Testbench para gate mux4way16");
    $dumpfile("signals.vcd");
    $dumpvars(0,tb_mux4way16);

    # 0 in_a = 16'h0000; in_b = 16'h1111; in_c = 16'h2222; in_d = 16'h3333; sel = 2'b00;
    # 10 sel = 2'b01;
    # 10 sel = 2'b10;
    # 10 sel = 2'b11;
    # 10 $finish;
  end

  // Monitora os sinais
  initial begin
    $monitor("t=%03d: \ta=%d,b=%d,c=%d,d=%d,y=%d\n",$time,in_a,in_b,in_c,in_d,out_y);
  end

endmodule
