`timescale 1ns / 1ps
`define SIZE 16

module SnakeGame(
    input wire inputClock,
    input wire inputUpButton,
    input wire inputDownButton,
    input wire inputLeftButton,
    input wire inputRightButton,
    input wire inputResetButton,

    output wire [2:0] vgaRed,
    output wire [2:0] vgaGreen,
    output wire [1:0] vgaBlue,
    output wire [7:0] LED,
    output wire h_sync,
    output wire v_sync
    );

    wire UPbtn;
    wire DOWNbtn;
    wire LEFTbtn;
    wire RIGHTbtn;
    wire RESETbtn;

    wire VGAclock;
    wire updateClock;

    wire [9:0] pixX;
    wire [8:0] pixY;
    wire horSync;
    wire verSync;

    wire [4:0] direction1;
    assign LED = snakeSize;

    wire [10*`SIZE-1:0] snakeX;
    wire [9*`SIZE-1:0] snakeY;

    wire [7:0] snakeSize;
    wire [9:0] foodX;
    wire [8:0] foodY;

    wire snake1;
    wire food1;
    wire boundaries1;
    wire death1;
    wire nonDeath;
    wire exitBounds;

    wire [2:0] vgaRed1;
    wire [2:0] vgaGreen1;
    wire [1:0] vgaBlue1;

    db dbUp(
    .inBtn(inputUpButton),
    .inputClock(inputClock),
    .outputDB(UPbtn)
    );

    db dbDown(
    .inBtn(inputDownButton),
    .inputClock(inputClock),
    .outputDB(DOWNbtn)
    );

    db dbLeft(
    .inBtn(inputLeftButton),
    .inputClock(inputClock),
    .outputDB(LEFTbtn)
    );

    db dbRight(
    .inBtn(inputRightButton),
    .inputClock(inputClock),
    .outputDB(RIGHTbtn)
    );

    db dbReset(
    .inBtn(inputResetButton),
    .inputClock(inputClock),
    .outputDB(RESETbtn)
    );

    masterClk clockDivider(
    .inputClock(inputClock),
    .outputVGA(VGAclock),
    .outputUpdate(updateClock)
    );

    controlVGA controlVGA1(
    .inputVGA(VGAclock),
    .inputRST(RESETbtn),
    .outputX(pixX),
    .outputY(pixY),
    .h_sync(horSync),
    .v_sync(verSync)
    );

    dirBehavior dirBehavior1(
    .inputUpButton(UPbtn),
    .inputDownButton(DOWNbtn),
    .inputLeftButton(LEFTbtn),
    .inputRightButton(RIGHTbtn),
    .inputResetButton(RESETbtn),
    .outputDir(direction1)
    );

    snakeBehavior snakeBehavior1(
    .inputUpdateClk(updateClock),
    .inputRST(RESETbtn),
    .inputDir(direction1),
    .outputSnakeX(snakeX),
    .outputSnakeY(snakeY)
    );

    foodBehavior foodBehavior1(
    .inputUpdateClk(updateClock),
    .inputRST(RESETbtn),
    .inputNonDeath(nonDeath),
    .outputSize(snakeSize),
    .outputFoodX(foodX),
    .outputFoodY(foodY)
    );

    collisionBehavior collisionBehavior1(
    .inputX(pixX),
    .inputY(pixY),
    .inputXSnake(snakeX),
    .inputYSnake(snakeY),
    .inputSize(snakeSize),
    .inputFoodX(foodX),
    .inputFoodY(foodY),
    .outputSnake(snake1),
    .outputFood(food1),
    .outputBoundaries(boundaries1),
    .outputDeath(death1),
    .outputNonDeath(nonDeath),
    .outputExitBounds(exitBounds)
    );

    pixelBehavior pixelBehavior1(
    .inputRST(RESETbtn),
    .inputSnake(snake1),
    .inputFood(food1),
    .inputBoundaries(boundaries1),
    .inputDeath(death1),
    .inputExitBounds(exitBounds),
    .vgaRed(vgaRed1),
    .vgaGreen(vgaGreen1),
    .vgaBlue(vgaBlue1)
    );

    assign vgaRed = vgaRed1;
    assign vgaGreen = vgaGreen1;
    assign vgaBlue = vgaBlue1;

    assign h_sync = horSync;
    assign v_sync = verSync;

endmodule
