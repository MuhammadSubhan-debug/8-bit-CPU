module fourbitAdder(sum,cout,A,B,cin);
input [7:0]A;
input [7:0]B;
input cin;
output [7:0]sum;
output cout;
wire c1,c2,c3,c4,c5,c6,c7;
fullAdder fa1(A[0],B[0], cin,sum[0],c1);
fullAdder fa2(A[1],B[1], c1,sum[1],c2);
fullAdder fa3(A[2],B[2], c2,sum[2],c3);
fullAdder fa4(A[3],B[3], c3,sum[3],c4);
fullAdder fa5(A[4],B[4], c4,sum[4],c5);
fullAdder fa6(A[5],B[5], c5,sum[5],c6);
fullAdder fa7(A[6],B[6], c6,sum[6],c7);
fullAdder fa8(A[7],B[7], c7,sum[7],cout);

endmodule
