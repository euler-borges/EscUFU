module gnand(input wire ina, input wire inb,output wire out);

    assign out = ~(ina & inb);

endmodule