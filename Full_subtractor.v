//Data Flow Modelling
/*module full_subtractor(input a,b,brrin,output diff,brr);
assign diff=a^b^brrin;
assign brr=b&brrin |~a&brrin |~a&b;
endmodule*/

//Behavioral Modelling
/* module full_subtractor(input a,b,brrin,output reg diff,brr);
always@(a or b or brrin)begin
diff=a^b^brrin;
brr=b&brrin |~a&brrin |~a&b;
end
endmodule */

//Gate Level Modelling
module full_subtractor(input a,b,brrin,output diff,brr);
wire y1,y2,y3,y4;
xor G1(y1,a,b);
xor G2(diff,y1,brrin);
and G3(y2,~a,b);
and G4(y3,~a,brrin);
and G5(y4,b,brrin);
or G6(brr,y2,y3,y4);
endmodule
