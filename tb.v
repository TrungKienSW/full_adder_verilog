`timescale 1ps/1ps
module full_adder_tb;
    reg a, b, c_in;
    wire s, c_out;

   full_adder dut (
    .a(a), 
    .b(b),
    .c_in(c_in),
    .s(s), 
    .c_out(c_out)
    );

    initial begin
      $monitor("a = %b, b = %b, c_in = %b, s= %b, c_out = %b", a, b, c_in, s, c_out);

        a = 0; b = 0; c_in = 0;
        #1;
        a = 0; b = 1; c_in = 0;
        #1
        a = 1; b = 0; c_in = 0;
        #1
        a = 1; b = 1; c_in = 0;
        #1
        a = 0; b = 0; c_in = 1;
        #1;
        a = 0; b = 1; c_in = 1;
        #1
        a = 1; b = 0; c_in = 1;
        #1
        a = 1; b = 1; c_in = 1;
        #1
        $finish;

        
    end

    initial begin
        $dumpfile("dump.vcd"); $dumpvars;
    end
    
endmodule