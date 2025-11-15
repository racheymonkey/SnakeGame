`timescale 1ns / 1ps

module db(
    input wire inBtn,
    input wire inputClock,
    output wire outputDB
    );

    wire [17:0] dividedClk_inc;
    reg [16:0] dividedClk;
    reg enableClk;
    reg enableClk_d;

    reg VLDinstance;
    reg [2:0] stepD;

    initial begin
        dividedClk <= 0;
        enableClk <= 0;
        enableClk_d <= 0;

        VLDinstance <= 0;
        stepD <= 0;
    end

   assign dividedClk_inc = dividedClk + 1;

   always @ (posedge inputClock)
   begin
      dividedClk <= dividedClk_inc[16:0];
      enableClk <= dividedClk_inc[17];
      enableClk_d <= enableClk;
   end

   always @ (posedge inputClock)
     if (enableClk)
       begin
          stepD[2:0]  <= {inBtn, stepD[2:1]};
       end

   always @ (posedge inputClock)
     VLDinstance <= ~stepD[0] & stepD[1] & enableClk_d;

   assign outputDB = VLDinstance;
endmodule
