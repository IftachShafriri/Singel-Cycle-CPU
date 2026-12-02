`include "Include/Opcodes.v"
`include "Include/DATA.v"

module ALU_tb;

localparam WIDTH = `Data_WIDTH; 

reg [WIDTH - 1 : 0] a, b;
reg [`ALU_OPCODE_WIDTH - 1 : 0] op;
reg [WIDTH - 1 : 0] expected;

wire [WIDTH - 1 : 0] y;
wire overflow, carry, zero;

ALU dut(.a(a),
        .b(b),
        .ALU_OP(op),
        .y(y),
        .overflow(overflow),
        .carry(carry),
        .zero(zero));

integer j;

initial 
begin

for (j = 0; j < 10; j = j + 1) begin
    a = $random;
    b = $random;
    op = $random;

    while (op > `ALU_SHIFT_CYCLE) begin
        op = $random;
    end

    if (op >= `ALU_SHIFT_LEFT)
        b = b % WIDTH;

    case(op)
    `ALU_ADD: expected = a + b; // ADD, ADDI
    `ALU_SUB: expected = a - b; // SUB
    `ALU_AND: expected = a & b; // AND
    `ALU_OR: expected = a | b; // OR
    `ALU_XOR: expected = a ^ b; // XOR
    `ALU_NOT: expected = ~b; // NOT
    `ALU_EQ: expected = (a == b); // Equal
    `ALU_LT: expected = ($signed(a) < $signed(b)); // Less than
    `ALU_SHIFT_LEFT: expected = a << b; // SHL
    `ALU_SHIFT_RIGHT: expected = a >> b; // SHR
    `ALU_SHIFT_RIGHT_SIGN: expected = $signed(a) >>> b;
    `ALU_SHIFT_CYCLE: // SHL Cycle
        if (b == 0)
            expected = a;
        else
            expected = (a << b) | (a >> (WIDTH - b));

    default: expected = {WIDTH{1'b0}};
    endcase

    #1;
    if (y === expected)
        $display("PASS");
    else
        $display("FAIL");

    #1;
    $display("a = %b, b = %b, y = %b, expected = %b, overflow = %b, carry = %b, zero = %b",
              a, b, y, expected, overflow, carry, zero);
end


// Carry
a = 32'hFFFFFFFF;
b = 32'h00000001;
op = `ALU_ADD;
#1;
$display("a = %b, b = %b, op = %b, y = %b, overflow = %b, carry = %b, zero = %b",
          a, b, op, y, overflow, carry, zero);


// Overflow
a = 32'h7FFFFFFF;
b = 32'h00000001;
op = `ALU_ADD;
#1;
$display("a = %b, b = %b, op = %b, y = %b, overflow = %b, carry = %b, zero = %b",
          a, b, op, y, overflow, carry, zero);


// Shift Right
a = 32'd6;
b = 32'd4;
op = `ALU_SHIFT_RIGHT;
#1;
$display("a = %b, b = %b, op = %b, y = %b", a, b, op, y);


// Equal
a = 32'd6;
b = 32'd4;
op = `ALU_EQ;
#1;
$display("a = %b, b = %b, op = %b, y = %b", a, b, op, y);


// Less than
a = 32'd6;
b = 32'd0;
op = `ALU_LT;
#1;
$display("a = %b, b = %b, op = %b, y = %b", a, b, op, y);


// Shift Left
a = 32'd6;
b = 32'd0;
op = `ALU_SHIFT_LEFT;
#1;
$display("a = %b, b = %b, op = %b, y = %b", a, b, op, y);


// NOT
b = 32'd0;
op = `ALU_NOT;
#1;
$display("b = %b, op = %b, y = %b", b, op, y);


// SUB
a = 32'h80000000;
b = 32'd1;
op = `ALU_SUB;
#1;
$display("a = %b, b = %b, op = %b, y = %b, overflow = %b, carry = %b, zero = %b",
          a, b, op, y, overflow, carry, zero);


// Arithmetic Shift Right
a = 32'hFFFFFFFF;
b = 32'd1;
op = `ALU_SHIFT_RIGHT_SIGN;
#1;
$display("a = %b, b = %b, op = %b, y = %b", a, b, op, y);


// Shift Cycle
a = 32'hFFFFFFFF;
b = 32'd1;
op = `ALU_SHIFT_CYCLE;
#1;
$display("a = %b, b = %b, op = %b, y = %b", a, b, op, y);

$finish;
end
endmodule