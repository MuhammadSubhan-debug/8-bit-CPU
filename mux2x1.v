module mux2x1(y,i0,i1,s0);
input i0,i1,s0;
output y;
wire wa1,wa2,wwn1;
not n1(wn1,s0);

and a1(wa1,i0,wn1);

and a2(wa2,i1,s0);

or o1(y,wa1,wa2);

endmodule

