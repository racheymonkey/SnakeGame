`timescale 1ns / 1ps

module pixelBehavior(
    input wire inputRST,
    input wire inputSnake,
    input wire inputFood,
    input wire inputBoundaries,
    input wire inputDeath,
    input wire inputExitBounds,
    output wire [2:0] vgaRed,
    output wire [2:0] vgaGreen,
    output wire [1:0] vgaBlue
    );

    reg [2:0] vgaRed1;
    reg [2:0] vgaGreen1;
    reg [1:0] vgaBlue1;

    reg found_death;

    initial begin
        vgaRed1 <= 3'b000;
        vgaGreen1 <= 3'b000;
        vgaBlue1 <= 2'b00;

        found_death <= 0;
    end

    always @(posedge inputRST or posedge inputDeath) begin
        if (inputRST) begin
            found_death <= 0;
        end
        else begin
            found_death <= 1;
        end
    end

    always @(inputRST or inputSnake or inputFood or inputBoundaries or inputExitBounds) begin
        if (inputRST) begin
            vgaRed1 <= 3'b000;
            vgaGreen1 <= 3'b000;
            vgaBlue1 <= 2'b00;
        end
        else begin
            if (inputExitBounds) begin
                vgaRed1 <= 3'b000;
                vgaGreen1 <= 3'b000;
                vgaBlue1 <= 2'b00;
            end
            else if (found_death) begin
                vgaRed1 <= 3'b111;
                vgaGreen1 <= 3'b111;
                vgaBlue1 <= 2'b11;
            end

            else if (inputSnake) begin
                vgaRed1 <= 3'b000;
                vgaGreen1 <= 3'b111;
                vgaBlue1 <= 2'b00;
            end

            else if (inputFood) begin
                vgaRed1 <= 3'b111;
                vgaGreen1 <= 3'b000;
                vgaBlue1 <= 2'b00;
            end

            else if (inputBoundaries) begin
                vgaRed1 <= 3'b000;
                vgaGreen1 <= 3'b000;
                vgaBlue1 <= 2'b11;
            end

            else begin
                vgaRed1 <= 3'b000;
                vgaGreen1 <= 3'b000;
                vgaBlue1 <= 2'b00;
            end
        end
    end

    assign vgaRed = vgaRed1;
    assign vgaGreen = vgaGreen1;
    assign vgaBlue = vgaBlue1;

endmodule
