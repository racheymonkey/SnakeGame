`timescale 1ns / 1ps

module dirBehavior(
    input wire inputUpButton,
    input wire inputDownButton,
    input wire inputLeftButton,
    input wire inputRightButton,
    input wire inputResetButton,
    output [4:0] outputDir
    );

    reg [4:0] direction1;

    initial begin
        direction1 = 5'b00001;
    end

    always @(
    posedge inputResetButton or
    posedge inputUpButton or
    posedge inputDownButton or
    posedge inputLeftButton or
    posedge inputRightButton
    ) begin
        if (inputResetButton) begin
            direction1 <= 5'b00001;
        end else if (inputUpButton) begin
            direction1 <= 5'b10000;
        end else if (inputDownButton) begin
            direction1 <= 5'b01000;
        end else if (inputLeftButton) begin
            direction1 <= 5'b00100;
        end else begin
            direction1 <= 5'b00010;
        end
    end

    assign outputDir = direction1;
endmodule
