
module decoder_4x16 (
    input [3:0] A,
    output [15:0] Y
);

    wire nA3, nA2, nA1, nA0;

    not (nA3, A[3]);
    not (nA2, A[2]);
    not (nA1, A[1]);
    not (nA0, A[0]);

    and (Y[0],  nA3, nA2, nA1, nA0);
    and (Y[1],  nA3, nA2, nA1, A[0]);
    and (Y[2],  nA3, nA2, A[1], nA0);
    and (Y[3],  nA3, nA2, A[1], A[0]);

    and (Y[4],  nA3, A[2], nA1, nA0);
    and (Y[5],  nA3, A[2], nA1, A[0]);
    and (Y[6],  nA3, A[2], A[1], nA0);
    and (Y[7],  nA3, A[2], A[1], A[0]);

    and (Y[8],  A[3], nA2, nA1, nA0);
    and (Y[9],  A[3], nA2, nA1, A[0]);
    and (Y[10], A[3], nA2, A[1], nA0);
    and (Y[11], A[3], nA2, A[1], A[0]);

    and (Y[12], A[3], A[2], nA1, nA0);
    and (Y[13], A[3], A[2], nA1, A[0]);
    and (Y[14], A[3], A[2], A[1], nA0);
    and (Y[15], A[3], A[2], A[1], A[0]);

endmodule
 
