`include "mux_8x1.v"
module mux8x1tb;
reg [7:0]i;
reg [2:0]s;
wire y;
mux_8x1 dut(i,s,y);
initial begin 
repeat (10) begin
i=$random();
s=$random();
#10;
$display("i0=%b,i1=%b,i2=%b,i3=%b,i4=%b,i5=%b,i6=%b,i7=%b,s0=%b,s1=%b,s2=%b,y=%b",i[0],i[1],i[2],i[3],i[4],i[5],i[6],i[7],s[0],s[1],s[2],y);
end
end
endmodule
