//ALU Implementation using Macro
module top();

    parameter ADD         = 4'b0001;
    parameter SUB         = 4'b0010;
    parameter MUL         = 4'b0011;
    parameter DIV         = 4'b0100;
    parameter MOD         = 4'b0101;
    parameter POW         = 4'b0110;
    parameter LEFT_SHIFT  = 4'b0111;
    parameter RIGHT_SHIFT = 4'b1000;

    `define ALU(op1,op2,oper) \
        ((oper)==ADD)         ? ((op1)+(op2)) : \
        ((oper)==SUB)         ? ((op1)-(op2)) : \
        ((oper)==MUL)         ? ((op1)*(op2)) : \
        ((oper)==DIV)         ? ((op1)/(op2)) : \
        ((oper)==MOD)         ? ((op1)%(op2)) : \
        ((oper)==POW)         ? ((op1)**(op2)) : \
        ((oper)==LEFT_SHIFT)  ? ((op1)<<(op2)) : \
        ((oper)==RIGHT_SHIFT) ? ((op1)>>(op2)) : \
                                 32'd0

    integer result;

    initial begin
        result = `ALU(3, 7, MUL);
        $display("3 * 7 = %0d", result);
        result = `ALU(10, 20, ADD);
        $display("10 + 20 = %0d", result);
        result = `ALU(100, 90, SUB);
        $display("100 - 90 = %0d", result);
        result = `ALU(15, 2, DIV);
        $display("15 / 2 = %0d", result);
        result = `ALU(15, 2, MOD);
        $display("15 %% 2 = %0d", result);	
        result = `ALU(15, 2, LEFT_SHIFT);
        $display("15 << 2 = %0d", result);
        result = `ALU(15, 2, RIGHT_SHIFT);
        $display("15 >> 2 = %0d", result);
    end

endmodule 
