module mux4x1(y,i0,i1,i2,i3,s0,s1);
input i0,i1,i2,i3,s0,s1;
output y;
wire wa1,wa2,wa3,wa4,wn1,wn2;
not n1(wn1,s0);
not n2(wn2,s1);

and a1(wa1,i0,wn2,wn1);

and a2(wa2,i1,wn2,s0);
and a3(wa3,i2,s1,wn1);
and a4(wa4,i3,s0,s1);
or o1(y,wa1,wa2,wa3,wa4);

endmodule


