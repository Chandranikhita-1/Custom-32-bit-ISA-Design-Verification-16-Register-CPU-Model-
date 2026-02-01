`timescale 1ns / 1ps

//Comparison

module cmp(
    input wire [31:0] a,
    input wire [31:0] b,
    output wire [2:0] cc
    );
                  
  reg eq, le, leq;
  assign cc[0]=eq;
  assign cc[1]=le;
  assign cc[2]=leq;
  integer count,i;

  always@(*)begin
    eq=1'b0;
    le=1'b0;
    leq=1'b0;
    count=1'd0;
    for(i=0;i<32;i=i+1) begin   //equality checking
      if(a[i]==b[i])begin
        count = count+1;
      end
      if(count==32) begin
        eq=1'b1;
      end
    end

    for(i=31;i>0;i=i-1)begin:loop   //less than
      if(a[i]!=b[i])begin
        if(a[i]<b[i])begin
          le=1'b1;
           disable loop;
        end
      end
    end

     //less than or equal
     if(eq|le==1)begin
        leq=1'b1;
      end
    end

endmodule

