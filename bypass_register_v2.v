module bypass_register(enable,A,sel,clk,rst,out);

parameter RSTTYPE="SYNC";
parameter DATA_WIDTH=18;

input sel,clk,rst,enable;
input [DATA_WIDTH-1:0]A;
reg [DATA_WIDTH-1:0]A_reg;
output reg [DATA_WIDTH-1:0]out;

always@(posedge clk) begin

if(RSTTYPE=="SYNC") begin

if(rst)
A_reg<=0;

else begin
if(enable)
A_reg<=A;
end

end
end


always@(posedge clk or posedge rst) begin

if(RSTTYPE=="ASYNC") begin

if(rst)
A_reg<=0;

else begin
if(enable)
A_reg<=A;
end

end
end


always@(*) begin

if(sel)
out<=A_reg;

else
out<=A;

end

endmodule