module mux_21(i0,i1,s,y);
input i0,i1,s;
output reg y;
always @ (*) begin 
if (s==0)
y=i0;
else
y=i1;
end 
endmodule


module mux_4x1(i,s,y);
input [3:0]i;
input [1:0]s;
output y;
wire n1,n2;
mux_21 m1(.i0(i[0]),.i1(i[1]),.s(s[1]),.y(n1));
mux_21 m2(.i0(i[2]),.i1(i[3]),.s(s[1]),.y(n2));
mux_21 m3(.i0(n1),.i1(n2),.s(s[0]),.y(y));
endmodule
//8x1using 4x1 and 2x1//
module mux_8x1(i,s,y);
input [7:0]i;
input [2:0]s;
output y;
wire n1,n2;
mux_4x1 m1(.i(i[3:0]),.s(s[1:0]),.y(n1));
mux_4x1 m2(.i(i[7:4]),.s(s[1:0]),.y(n2));
mux_21 m3(.i0(n1),.i1(n2),.s(s[2]),.y(y));
endmodule




//8x1_mux Behavioral modeling
//module mux_8x1(i,s,y);
//input [7:0]i;
//input [2:0]s;
//output reg y;
//always @ (*) begin
//case(s)
//3'b000 : begin y=i[0]; end
//3'b001 : begin y=i[1]; end
//3'b010 : begin y=i[2]; end
//3'b011 : begin y=i[3]; end
//3'b100 : begin y=i[4]; end
//3'b101 : begin y=i[5]; end
//3'b110 : begin y=i[6]; end
//3'b111 : begin y=i[7]; end
//endcase
//end
//endmodule

