module cpu(clk, result, PC, AR, IR, DR, AC, opcode);

input clk;
output [7:0] result;

output reg [3:0] PC = 4'b0000;
output reg [3:0] AR = 4'b0000;
output reg [7:0] IR = 8'b00000000;
output reg [7:0] DR = 8'b00000000;
output reg [7:0] AC = 8'b00000000;
output reg [3:0] opcode = 4'b0000;
input clk;
output [7:0] result;

reg reset = 1'b0;

initial
begin
    #10 reset = 1'b0;
end

wire [3:0] count;
wire [15:0] control;

wire [7:0] memoryData;
wire [7:0] aluResult;
wire aluCout;

control_unit CU(
    .clk(clk),
    .reset(reset),
    .count(count),
    .control(control)
);

memory MEM(
    .address(AR),
    .data(memoryData)
);

alu ALU1(
    .a(AC),
    .b(DR),
    .op_code(opcode),
    .result(aluResult),
    .cout(aluCout)
);

assign result = aluResult;

always @(posedge clk)
begin
    if(reset)
    begin
        PC <= 4'b0000;
        AR <= 4'b0000;
        IR <= 8'b00000000;
        DR <= 8'b00000000;
        AC <= 8'b00000000;
        opcode <= 4'b0000;
    end

    else
    begin
        if(control[0])
        begin
            AR <= PC;
        end

        else if(control[1])
        begin
            IR <= memoryData;
            PC <= PC + 1'b1;
        end

        else if(control[2])
        begin
            AR <= IR[3:0];
            opcode <= IR[7:4];
        end

        else if(control[3])
        begin
            if(opcode == 4'b0000)
                DR <= memoryData;
        end

        else if(control[4])
        begin
            if(opcode == 4'b0000)
                AC <= DR;
        end
    end
end

endmodule

