module full_adder (a, b, c_in, s,  c_out);
    input wire  a, b, c_in;
    output wire s, c_out;

    wire w1, w2, w3;

    half_adder ha1 (.a(a), .b(b), .s(w2), .c_out(w1));
    half_adder ha2 (.a(w2), .b(c_in), .s(s), .c_out(w3));
    
    assign c_out = w1 | w3;


endmodule

module half_adder (a, b, s, c_out);
    input wire a, b;
    output wire s, c_out;

assign s = a^b;
assign c_out = a&b;


endmodule