`timescale 1ns / 1ps

module controlVGA(
    input wire inputVGA,
    input wire inputRST,
    output [9:0] outputX,
    output [8:0] outputY,
    output h_sync,
    output v_sync
    );

    parameter hpixels = 800;
    parameter vlines = 521;
    parameter hpulse = 96;
    parameter vpulse = 2;
    parameter hbp = 144;
    parameter hfp = 784;
    parameter vbp = 31;
    parameter vfp = 511;

    reg [9:0] pixX;
    reg [9:0] pixY;

    initial begin
        pixX <= 0;
        pixY <= 0;
    end

    assign h_sync = (pixX < hpulse) ? 0:1;
    assign v_sync = (pixY < vpulse) ? 0:1;

    always @(posedge inputVGA or posedge inputRST)
    begin
        if (inputRST == 1)
        begin
            pixX <= 0;
            pixY <= 0;
        end
        else
        begin
            if (pixX < hpixels - 1)
                pixX <= pixX + 1;
            else
            begin
                pixX <= 0;
                if (pixY < vlines - 1) begin
                    pixY <= pixY + 1;
                end else begin
                    pixY <= 0;
                end
            end
        end
    end

    assign outputX = pixX-hbp;
    assign outputY = pixY-vbp;

endmodule
