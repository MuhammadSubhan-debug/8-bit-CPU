module halfAdder(in1, in2, carry, sum);
input in1, in2;
output sum, carry;

and a1(carry, in1, in2);
xor x1(sum, in1, in2);

endmodule


module fullAdder(A, B, Cin, Sum, Cout);
input A, B, Cin;
output Sum, Cout;

wire sum1;
wire carry1;
wire carry2;


halfAdder h1(A, B, carry1, sum1);
halfAdder h2(sum1, Cin, carry2, Sum);

or o1(Cout, carry1, carry2);

endmodule