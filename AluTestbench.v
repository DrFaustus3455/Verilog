`timescale 1ns/1ps

module tb_ALU;

reg A, B;
reg [1:0] ALUControl;
wire Result, Carry, Zero;

ALU UUT(
    .A(A),
    .B(B),
    .ALUControl(ALUControl),
    .Result(Result),
    .Carry(Carry),
    .Zero(Zero)
);

initial begin
    $dumpfile("ALU.vcd");
    $dumpvars(0, tb_ALU);

    $display("A B ALU | Result Carry Zero");
    $display("--------------------------");

    // AND
    ALUControl = 2'b00;
    A=0; B=0; #10 $display("%b %b %b | %b %b %b", A,B,ALUControl,Result,Carry,Zero);
    A=0; B=1; #10 $display("%b %b %b | %b %b %b", A,B,ALUControl,Result,Carry,Zero);
    A=1; B=0; #10 $display("%b %b %b | %b %b %b", A,B,ALUControl,Result,Carry,Zero);
    A=1; B=1; #10 $display("%b %b %b | %b %b %b", A,B,ALUControl,Result,Carry,Zero);

    // OR
    ALUControl = 2'b01;
    A=0; B=0; #10 $display("%b %b %b | %b %b %b", A,B,ALUControl,Result,Carry,Zero);
    A=0; B=1; #10 $display("%b %b %b | %b %b %b", A,B,ALUControl,Result,Carry,Zero);
    A=1; B=0; #10 $display("%b %b %b | %b %b %b", A,B,ALUControl,Result,Carry,Zero);
    A=1; B=1; #10 $display("%b %b %b | %b %b %b", A,B,ALUControl,Result,Carry,Zero);

    // ADD
    ALUControl = 2'b10;
    A=0; B=0; #10 $display("%b %b %b | %b %b %b", A,B,ALUControl,Result,Carry,Zero);
    A=0; B=1; #10 $display("%b %b %b | %b %b %b", A,B,ALUControl,Result,Carry,Zero);
    A=1; B=0; #10 $display("%b %b %b | %b %b %b", A,B,ALUControl,Result,Carry,Zero);
    A=1; B=1; #10 $display("%b %b %b | %b %b %b", A,B,ALUControl,Result,Carry,Zero);

    // SUB
    ALUControl = 2'b11;
    A=0; B=0; #10 $display("%b %b %b | %b %b %b", A,B,ALUControl,Result,Carry,Zero);
    A=0; B=1; #10 $display("%b %b %b | %b %b %b", A,B,ALUControl,Result,Carry,Zero);
    A=1; B=0; #10 $display("%b %b %b | %b %b %b", A,B,ALUControl,Result,Carry,Zero);
    A=1; B=1; #10 $display("%b %b %b | %b %b %b", A,B,ALUControl,Result,Carry,Zero);

    $finish;
end

endmodule