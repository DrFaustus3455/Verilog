module alu(
    input [31:0] A,
    input [2:0] B,
    input reg [31:0] Result,
    output zero
);


  wire B_in;
  wire sum;

  assign B_in = (ALUControl[0]) ? ~B : B;

  assign sum = A + B_in + ALUControl[0];

  always @(*) begin
    case (ALUControl[1:0])
         2'b00: Result = Sum;
         2'b01: Result = Sum;
         2'b10: Result = A & B;
         2'b11: Result = A | B;
    endcase
  end

  assign zero = (result == 32'b0)

endmodule