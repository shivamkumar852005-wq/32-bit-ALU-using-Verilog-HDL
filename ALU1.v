`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 28.07.2026 23:36:55
// Design Name: 
// Module Name: ALU1
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module ALU1(
input [31:0] a,
input [31:0] b,
input [2:0] opcode,
output reg [31:0] result,
output reg zero,
output reg carry,
output reg sign,
output reg parity,
output reg overflow
    );
    always@(*)begin
    result = 0;
    carry = 0;
    overflow = 0;
    case(opcode)
    3'b000:begin {carry,result} = a + b;
   overflow = (~(a[31] ^ b[31])) & (a[31] ^ result[31]);
    end
    3'b001:begin result = a - b;end
    3'b010:begin result = a & b;end
    3'b011:begin result = a | b; end
    3'b100:begin result = a ^ b;end
    3'b101:begin result = ~a;end
    3'b110:begin result = a << b[3:0];end
    3'b111:begin result = a >> b[3:0];end
   default: begin
            result = 32'b0;
            carry  = 1'b0;
        end
    endcase
    if(result == 32'b0)
    zero = 1'b1;
    else
    zero = 1'b0;
    
    sign = result[31];
    parity = ~^result;
    end
endmodule
