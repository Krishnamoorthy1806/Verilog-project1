//Generate Conditional
module half_adder(a,b,sum,carry);
input a,b;
output sum,carry;
assign sum=a^b;
assign carry=a&b;
endmodule

module full_adder(a,b,cin,sum,carry);
input a,b,cin;
output sum,carry;
assign{carry,sum}=a+b+cin;
endmodule

module example(a,b,cin,sum,carry);
parameter sel=0;
input a,b,cin,sum,carry;
generate
if(sel)begin
half_adder h1(.a(a),.b(b),.sum(sum),.carry(carry));
end else
full_adder f1(.a(a),.b(b),.cin(cin),.sum(sum),.carry(carry));
endgenerate


