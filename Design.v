module ALU (
    input A, B,
    input [1:0] ALUControl,
    output reg Result,
    output reg Carry,
    output reg Zero
);

    reg sum;

    always @(*) begin
        case (ALUControl)
            2'b00: Result = A & B;          // AND
            2'b01: Result = A | B;          // OR
            2'b10: begin                   // ADD
                {Carry, Result} = A + B;
            end
            2'b11: begin                   // SUB
                {Carry, Result} = A - B;
            end
        endcase

        // Zero flag
        Zero = (Result == 0);
    end

endmodule