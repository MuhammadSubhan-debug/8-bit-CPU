module alu(a,b,op_code,result,cout);

input [7:0] a,b;
input [3:0] op_code;
output [7:0] result;
output cout;

wire [7:0] w_mux;
wire [7:0] w_notB;
wire [7:0] resultAU;

not n1(w_notB[0],b[0]);
not n2(w_notB[1],b[1]);
not n3(w_notB[2],b[2]);
not n4(w_notB[3],b[3]);
not n5(w_notB[4],b[4]);
not n6(w_notB[5],b[5]);
not n7(w_notB[6],b[6]);
not n8(w_notB[7],b[7]);

mux4x1 m1(w_mux[0],b[0],w_notB[0],1'b0,1'b1,op_code[1],op_code[2]);
mux4x1 m2(w_mux[1],b[1],w_notB[1],1'b0,1'b1,op_code[1],op_code[2]);
mux4x1 m3(w_mux[2],b[2],w_notB[2],1'b0,1'b1,op_code[1],op_code[2]);
mux4x1 m4(w_mux[3],b[3],w_notB[3],1'b0,1'b1,op_code[1],op_code[2]);
mux4x1 m5(w_mux[4],b[4],w_notB[4],1'b0,1'b1,op_code[1],op_code[2]);
mux4x1 m6(w_mux[5],b[5],w_notB[5],1'b0,1'b1,op_code[1],op_code[2]);
mux4x1 m7(w_mux[6],b[6],w_notB[6],1'b0,1'b1,op_code[1],op_code[2]);
mux4x1 m8(w_mux[7],b[7],w_notB[7],1'b0,1'b1,op_code[1],op_code[2]);

fourbitAdder ffa1(resultAU,cout,a,w_mux,op_code[0]);

wire [7:0] andAB;
wire [7:0] orAB;
wire [7:0] xorAB;

and a1(andAB[0],a[0],b[0]);
and a2(andAB[1],a[1],b[1]);
and a3(andAB[2],a[2],b[2]);
and a4(andAB[3],a[3],b[3]);
and a5(andAB[4],a[4],b[4]);
and a6(andAB[5],a[5],b[5]);
and a7(andAB[6],a[6],b[6]);
and a8(andAB[7],a[7],b[7]);

or o1(orAB[0],a[0],b[0]);
or o2(orAB[1],a[1],b[1]);
or o3(orAB[2],a[2],b[2]);
or o4(orAB[3],a[3],b[3]);
or o5(orAB[4],a[4],b[4]);
or o6(orAB[5],a[5],b[5]);
or o7(orAB[6],a[6],b[6]);
or o8(orAB[7],a[7],b[7]);

xor xo1(xorAB[0],a[0],b[0]);
xor xo2(xorAB[1],a[1],b[1]);
xor xo3(xorAB[2],a[2],b[2]);
xor xo4(xorAB[3],a[3],b[3]);
xor xo5(xorAB[4],a[4],b[4]);
xor xo6(xorAB[5],a[5],b[5]);
xor xo7(xorAB[6],a[6],b[6]);
xor xo8(xorAB[7],a[7],b[7]);

wire [7:0] wAnot;

not na1(wAnot[0],a[0]);
not na2(wAnot[1],a[1]);
not na3(wAnot[2],a[2]);
not na4(wAnot[3],a[3]);
not na5(wAnot[4],a[4]);
not na6(wAnot[5],a[5]);
not na7(wAnot[6],a[6]);
not na8(wAnot[7],a[7]);

wire [7:0] muxLU;

mux4x1 m9(muxLU[0],andAB[0],orAB[0],xorAB[0],wAnot[0],op_code[0],op_code[1]);
mux4x1 m10(muxLU[1],andAB[1],orAB[1],xorAB[1],wAnot[1],op_code[0],op_code[1]);
mux4x1 m11(muxLU[2],andAB[2],orAB[2],xorAB[2],wAnot[2],op_code[0],op_code[1]);
mux4x1 m12(muxLU[3],andAB[3],orAB[3],xorAB[3],wAnot[3],op_code[0],op_code[1]);
mux4x1 m13(muxLU[4],andAB[4],orAB[4],xorAB[4],wAnot[4],op_code[0],op_code[1]);
mux4x1 m14(muxLU[5],andAB[5],orAB[5],xorAB[5],wAnot[5],op_code[0],op_code[1]);
mux4x1 m15(muxLU[6],andAB[6],orAB[6],xorAB[6],wAnot[6],op_code[0],op_code[1]);
mux4x1 m16(muxLU[7],andAB[7],orAB[7],xorAB[7],wAnot[7],op_code[0],op_code[1]);

mux2x1 m17(result[0],resultAU[0],muxLU[0],op_code[3]);
mux2x1 m18(result[1],resultAU[1],muxLU[1],op_code[3]);
mux2x1 m19(result[2],resultAU[2],muxLU[2],op_code[3]);
mux2x1 m20(result[3],resultAU[3],muxLU[3],op_code[3]);
mux2x1 m21(result[4],resultAU[4],muxLU[4],op_code[3]);
mux2x1 m22(result[5],resultAU[5],muxLU[5],op_code[3]);
mux2x1 m23(result[6],resultAU[6],muxLU[6],op_code[3]);
mux2x1 m24(result[7],resultAU[7],muxLU[7],op_code[3]);

endmodule
