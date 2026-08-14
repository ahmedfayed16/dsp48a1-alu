module Spartan_6_tb();
reg [17:0] A, B, D;
reg [7:0] OPMODE;
reg [47:0] C;
reg [47:0]PCIN;
reg [17:0] BCIN;
reg CARRYIN,CEA,CEB,CEC,CED,CEM,CEP,CECARRYIN,CEOPMODE,CLK;
reg RSTA,RSTB,RSTC,RSTD,RSTCARRYIN,RSTP,RSTM,RSTOPMODE;
wire CARRYOUT,CARRYOUTF;
wire [47:0] PCOUT;
wire [17:0] BCOUT;
wire [47:0] P;
wire [35:0]M;


Spartan_6 dut (A,B,C,D,
CLK,CARRYIN,
OPMODE,
BCIN,
RSTA,RSTB,RSTC,RSTD,RSTM,RSTP,RSTCARRYIN,RSTOPMODE,
CEA,CEB,CEC,CED,CEM,CEP,CECARRYIN,CEOPMODE,
PCIN,
BCOUT,PCOUT,P,M,CARRYOUT,CARRYOUTF);

     integer i=0;

    initial begin
        CLK = 0;
        forever 
        #1 CLK = ~CLK;
    end

    initial begin 
        RSTA=1;RSTB=1;RSTC=1;RSTD=1;RSTCARRYIN=1;RSTP=1;RSTM=1;RSTOPMODE=1;
        @(negedge CLK);
        for(i=0;i<10;i=i+1) begin
            A = $random;
            B = $random;
            D = $random;
            OPMODE = $random;
            C = $random;
            PCIN = $random;
            BCIN = $random;
            CARRYIN = $random;
            CECARRYIN = $random;
            CEA = $random;
            CEB = $random;
            CEC = $random;
            CED = $random;
            CEM = $random;
            CEP = $random;
            CEOPMODE = $random;
        @(negedge CLK);
        if (P!=0||PCOUT!=0||BCOUT!=0||M!=0) begin
            $display("Error in high Reset");
        end
        else begin
            $display("High Reset passed");
        end
        end



        RSTA=0;RSTB=0;RSTC=0;RSTD=0;RSTCARRYIN=0;RSTP=0;RSTM=0;RSTOPMODE=0;
        CEA=1;CEB=1;CEC=1;CED=1;CEM=1;CEP=1;CECARRYIN=1;CEOPMODE=1;
        repeat(3) @(negedge CLK);


       OPMODE=8'b11011101;
            A=20;
            B=10;
            C=350;
            D=25;
            repeat(2) @(negedge CLK);
        for(i=0;i<10;i=i+1) begin
            BCIN=$random;
            PCIN=$random;
            CARRYIN=$random;
            repeat(4) @(negedge CLK);
            if(BCOUT!='hf||P != 'h32|| PCOUT != 'h32||CARRYOUT != 1'b0||CARRYOUTF!=1'b0||M!='h12c) begin
                $display("Error in OPMODE 11011101");
            end
            else begin
                $display("OPMODE 11011101 passed");
            end
        end
           
        
        OPMODE=8'b00010000;
        for(i=0;i<10;i=i+1) begin
            BCIN=$random;
            PCIN=$random;
            CARRYIN=$random;
            repeat(3) @(negedge CLK);
            if(BCOUT!='h23||P != 0|| PCOUT != 0||CARRYOUT != 1'b0||CARRYOUTF!=1'b0||M!='h2bc) begin
                $display("Error in OPMODE 00010000");
            end
            else begin
                $display("OPMODE 00010000 passed");
            end
        end

       
       OPMODE = 8'b00001010;
       for(i=0;i<10;i=i+1) begin
            BCIN=$random;
            PCIN=$random;
            CARRYIN=$random;
            repeat(3) @(negedge CLK);
            if(BCOUT!='ha||P != PCOUT||CARRYOUT != CARRYOUTF||M!='hc8) begin
                $display("Error in OPMODE 00001010");
            end
            else begin
                $display("OPMODE 00001010 passed");
            end
        end



        OPMODE = 8'b10100111;
        A=5;
        B=6;
        PCIN=3000;
        for(i=0;i<10;i=i+1) begin
            BCIN=$random;
            CARRYIN=$random;
            repeat(3) @(negedge CLK);
            if(BCOUT!='h6||P != 'hfe6fffec0bb1|| PCOUT != 'hfe6fffec0bb1||CARRYOUT != 1'b1
            ||CARRYOUTF!=1'b1||M!='h1e) begin
                $display("Error in OPMODE 10100111");
            end
            else begin
                $display("OPMODE 10100111 passed");
            end
        end

       $stop;
    end

    initial begin
        $monitor(" A: %h, B: %h, D: %h, OPMODE: %b, C: %h, PCIN: %h, BCIN: %h, CARRYIN: %b, CECARRYIN: %b, CEA: %b, CEB: %b, CEC: %b, CED: %b, CEM: %b, CEP: %b, P: %h, PCOUT: %h, BCOUT: %h, CARRYOUT: %b, CARRYOUTF: %b, M: %h",
         A, B, D, OPMODE, C, PCIN, BCIN, CARRYIN,
            CECARRYIN, CEA, CEB, CEC, CED, CEM, CEP,
            P, PCOUT, BCOUT, CARRYOUT, CARRYOUTF,M);
    end
    endmodule



