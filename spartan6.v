module Spartan_6(
A,B,C,D,
CLK,CARRYIN,
OPMODE,
BCIN,
RSTA,RSTB,RSTC,RSTD,RSTM,RSTP,RSTCARRYIN,RSTOPMODE,
CEA,CEB,CEC,CED,CEM,CEP,CECARRYIN,CEOPMODE,
PCIN,
BCOUT,PCOUT,P,M,CARRYOUT,CARRYOUTF
);

input CLK,CARRYIN,RSTA,RSTB,RSTC,RSTD,RSTM,RSTP,RSTCARRYIN,RSTOPMODE,
CEA,CEB,CEC,CED,CEM,CEP,CECARRYIN,CEOPMODE;

input [17:0]A,B,D,BCIN;
input [7:0]OPMODE;
input [47:0]C,PCIN;

output [17:0]BCOUT;
output [47:0]P;
output [47:0]PCOUT;
output [35:0]M;
output CARRYOUT;
output CARRYOUTF;

wire [47:0]D_A_B_concatenated;
wire [35:0]A_B_product;
wire [11:0]temp_D_reg;
wire [47:0]temp_P_reg;
wire [35:0]A_B_product_reg;


wire [17:0]A_reg,B_reg,D_reg,A_reg_2,B_reg_2;
reg [17:0]B0_mux,B1_mux,pre_add_sub;
wire [7:0]OPMODE_reg;
wire [47:0]C_reg;
reg [47:0]X_reg,Z_reg;
wire carry_in;
reg carry_cascade_in;
reg [48:0]P_reg;

parameter DATA_WIDTH_2=48;
parameter DATA_WIDTH_3=1;
parameter DATA_WIDTH_4=8;
parameter DATA_WIDTH_5=36;
parameter A0REG=1'b0;
parameter A1REG=1'b1;
parameter B0REG=1'b0;
parameter B1REG=1'b1;
parameter CREG=1'b1;
parameter DREG=1'b1;
parameter MREG=1'b1;
parameter PREG=1'b1;
parameter CARRYINREG=1'b1;
parameter CARRYOUTREG=1'b1;
parameter OPMODEREG=1'b1;
parameter CARRYINSEL="OPMODE5";
parameter B_INPUT="DIRECT";


bypass_register A0_reg(CEA,A,A0REG,CLK,RSTA,A_reg);
bypass_register A1_Reg(CEA,A_reg,A1REG,CLK,RSTA,A_reg_2);
bypass_register B0_reg(CEB,B0_mux,B0REG,CLK,RSTB,B_reg);
bypass_register B1_reg(CEB,B1_mux,B1REG,CLK,RSTB,B_reg_2);
bypass_register #(.DATA_WIDTH(DATA_WIDTH_2)) C_Reg(CEC,C,CREG,CLK,RSTC,C_reg);
bypass_register D_Reg(CED,D,DREG,CLK,RSTD,D_reg);
bypass_register #(.DATA_WIDTH(DATA_WIDTH_5)) M_reg(CEM,A_B_product,MREG,CLK,RSTM,A_B_product_reg);
bypass_register #(.DATA_WIDTH(DATA_WIDTH_4)) OP_reg(CEOPMODE,OPMODE,OPMODEREG,CLK,RSTOPMODE,OPMODE_reg);
bypass_register #(.DATA_WIDTH(DATA_WIDTH_3)) CYI(CECARRYIN,carry_cascade_in,CARRYINREG,CLK,RSTCARRYIN,carry_in);
bypass_register #(.DATA_WIDTH(DATA_WIDTH_3)) CYO(CECARRYIN,P_reg[48],CARRYOUTREG,CLK,RSTCARRYIN,CARRYOUT);
bypass_register #(.DATA_WIDTH(DATA_WIDTH_2)) P_REG(CEP,temp_P_reg,PREG,CLK,RSTP,P);

assign BCOUT=B_reg_2;
assign temp_P_reg=P_reg[47:0];
assign temp_D_reg=D_reg[11:0];
assign D_A_B_concatenated={temp_D_reg,A_reg_2,B_reg_2};
assign A_B_product=A_reg_2*B_reg_2;
assign M=A_B_product_reg;
assign CARRYOUTF=CARRYOUT;
assign PCOUT=P;


always@(*) begin

if(B_INPUT=="DIRECT") 
B0_mux=B;

else if(B_INPUT=="CASCADE")
B0_mux=BCIN;

else
B0_mux=0;

end

always@(*) begin

if(!OPMODE_reg[6])
pre_add_sub=D_reg+B_reg;

else 
pre_add_sub=D_reg-B_reg;

end

always@(*) begin

if(OPMODE_reg[4])
B1_mux=pre_add_sub;

else
B1_mux=B_reg;

end

always@(*) begin

if(CARRYINSEL=="OPMODE5")
carry_cascade_in=OPMODE_reg[5];

else if(CARRYINSEL=="CARRYIN")
carry_cascade_in=CARRYIN;

else
carry_cascade_in=0;

end

always@(*) begin

case(OPMODE_reg[1:0])

2'b00 : X_reg=0;
2'b01 : X_reg=A_B_product_reg;
2'b10 : X_reg=PCOUT;
2'b11 : X_reg=D_A_B_concatenated;

endcase

end

always@(*) begin

case(OPMODE_reg[3:2])

2'b00 : Z_reg=0;
2'b01 : Z_reg=PCIN;
2'b10 : Z_reg=PCOUT;
2'b11 : Z_reg=C_reg;

endcase

end

always@(*) begin

if(!OPMODE_reg[7])
P_reg=Z_reg+X_reg+carry_in;

else 
P_reg=Z_reg-(X_reg+carry_in);

end

endmodule






































