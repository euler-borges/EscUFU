// modulos usados
`include "mux8way16.v"

module tb_mux8way16;

  // inputs
  reg [15:0] in_a;
  reg [15:0] in_b;
  reg [15:0] in_c;
  reg [15:0] in_d;
  reg [15:0] in_e;
  reg [15:0] in_f;
  reg [15:0] in_g;
  reg [15:0] in_h;
  reg [2:0] sel;
  // outputs
  wire [15:0] out_y;

  // Instancia da UUT (Unit Under Test)
  mux8way16 uut (.ina(in_a), .inb(in_b), .inc(in_c), .ind(in_d), .ine(in_e), .inf(in_f), .ing(in_g), .inh(in_h), .sel(sel), .out(out_y));

  // Como os sinais irao variar durante a simulacao
  initial begin
    $display("Testbench para gate mux8way16");
    $dumpfile("signals.vcd");
    $dumpvars(0,tb_mux8way16);

    # 0 in_a = 16'h0000; in_b = 16'h1111; in_c = 16'h2222; in_d = 16'h3333; in_e = 16'h4444; in_f = 16'h5555; in_g = 16'h6666; in_h = 16'h7777; sel = 3'b000;
    # 10 sel = 3'b001;
    # 10 sel = 3'b010;
    # 10 sel = 3'b011;
    # 10 sel = 3'b100;
    # 10 sel = 3'b101;
    # 10 sel = 3'b110;
    # 10 sel = 3'b111;
    # 10 $finish;
  end

  // Monitora os sinais
  initial begin
    $monitor("t=%03d: \ta=%d,b=%d,c=%d,d=%d,e=%d,f=%d,g=%d,h=%d,y=%d\n",$time,in_a,in_b,in_c,in_d,in_e,in_f,in_g,in_h,out_y);
  end

endmodule
