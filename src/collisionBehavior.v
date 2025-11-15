`timescale 1ns / 1ps
`define SIZE 16

module collisionBehavior(
    input wire [9:0] inputX,
    input wire [8:0] inputY,
    input wire [10*`SIZE-1:0] inputXSnake,
    input wire [9*`SIZE-1:0] inputYSnake,
    input wire [7:0] inputSize,
    input wire [9:0] inputFoodX,
    input wire [8:0] inputFoodY,
    output wire outputSnake,
    output wire outputFood,
    output wire outputBoundaries,
    output wire outputDeath,
    output wire outputNonDeath,
    output wire outputExitBounds
    );

    wire found_snake_head;
    reg found_snake_body;
    integer i;
    wire [7:0] snakeSize;
    reg nonDeath;
    reg death1;

    assign snakeSize = inputSize % `SIZE;

    initial begin
        found_snake_body <= 0;
    end

    always @(inputX, inputY) begin
        found_snake_body = 0;
        for (i = 1; i < `SIZE; i = i+1) begin
            if (found_snake_body == 0 && i < inputSize) begin
                found_snake_body = (inputX >= inputXSnake[10*i +:10] && inputX < inputXSnake[10*i+:10]+10
                               && inputY >= inputYSnake[9*i+:9] && inputY < inputYSnake[9*i+:9]+10);
            end
        end
    end

    always @(inputXSnake,inputYSnake,inputFoodX,inputFoodY) begin
        nonDeath = inputFoodX == inputXSnake[9:0] && inputFoodY == inputYSnake[8:0];

        death1 = 0;
        for (i = 4; i < `SIZE; i = i+1) begin
            if (death1 == 0 && i < inputSize) begin
                death1 = (inputXSnake[9:0] == inputXSnake[10*i +:10] && inputYSnake[8:0] == inputYSnake[9*i+:9]);
            end
        end

        death1 = death1 || ((inputXSnake[9:0] == 10) + (inputXSnake[9:0] == 620) + (inputYSnake[8:0] == 10) + (inputYSnake[8:0] == 460) == 1);
    end

    assign found_snake_head = (inputX >= inputXSnake[9:0] && inputX < inputXSnake[9:0]+10 &&
                            inputY >= inputYSnake[8:0] && inputY < inputYSnake[8:0]+10);

    assign outputSnake = (found_snake_head || found_snake_body);
    assign outputFood = (inputX >= inputFoodX && inputX < inputFoodX+10 && inputY >= inputFoodY && inputY < inputFoodY+10);
    assign outputBoundaries = ((inputX >= 0 && inputX < 20) || (inputX >= 620 && inputX < 640) ||
                         (inputY >= 0 && inputY < 20) || (inputY >= 460 && inputY < 480));
    assign outputDeath = death1;
    assign outputNonDeath = nonDeath;
    assign outputExitBounds = (inputX >= 640 || inputY >= 480);

endmodule
