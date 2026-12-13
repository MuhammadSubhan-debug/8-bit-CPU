module memory(address,data);
reg [7:0]mem[15:0];
output reg [7:0]data;
input [3:0]address;

initial
begin
    mem[0]  = 8'd10;
    mem[1]  = 8'd0;
    mem[2]  = 8'd0;
    mem[3]  = 8'd0;
    mem[4]  = 8'd0;
    mem[5]  = 8'd0;
    mem[6]  = 8'd0;
    mem[7]  = 8'd0;
    mem[8]  = 8'd0;
    mem[9]  = 8'd0;
    mem[10] = 8'd6;
    mem[11] = 8'd0;
    mem[12] = 8'd0;
    mem[13] = 8'd0;
    mem[14] = 8'd0;
    mem[15] = 8'd0;
end
always @(address)
begin
data=mem[address];
end
endmodule

