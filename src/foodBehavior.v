`timescale 1ns / 1ps

module foodBehavior(
    input wire inputUpdateClk,
    input wire inputRST,
    input wire inputNonDeath,
    output wire [7:0] outputSize,
    output wire [9:0] outputFoodX,
    output wire [8:0] outputFoodY
    );

    reg foodGenerate;

    reg [7:0] snakeSize;

    reg [9:0] foodX;
    reg [8:0] foodY;

    reg [9:0] nextFoodX;
    reg [8:0] nextFoodY;

    initial begin
        foodGenerate <= 0;
        snakeSize <= 3;
        foodX <= 200;
        foodY <= 200;
        nextFoodX <= 0;
        nextFoodY <= 0;
    end

    always @(
    posedge inputRST or
    posedge inputUpdateClk) begin
        if (inputRST) begin
            nextFoodX = 20;
            nextFoodY = 20;
        end else begin
            nextFoodX = (nextFoodX + 10)% 600;
            nextFoodY = (nextFoodY + 10)% 440;
        end
    end

    always @(posedge inputRST or posedge inputNonDeath) begin
        if (inputRST) begin
            foodGenerate = 0;
            snakeSize = 3;
            foodX = 200;
            foodY = 200;
        end else begin
            snakeSize = snakeSize + 1;
            foodX = nextFoodX + 20;
            foodY = nextFoodY + 20;
        end
    end

    assign outputSize = snakeSize;
    assign outputFoodX = foodX;
    assign outputFoodY = foodY;

endmodule
