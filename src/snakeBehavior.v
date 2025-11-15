`timescale 1ns / 1ps
`define SIZE 16

module snakeBehavior(
    input wire inputUpdateClk,
    input wire inputRST,
    input wire [4:0] inputDir,
    output wire [10*`SIZE-1:0] outputSnakeX,
    output wire [9*`SIZE-1:0] outputSnakeY
    );

    integer i;

    reg [9:0] snakeX[`SIZE:0];
    reg [8:0] snakeY[`SIZE:0];

    initial begin
        for (i = 0; i < `SIZE; i = i+1) begin
            snakeX[i] <= 320;
            snakeY[i] <= 240;
        end
    end

/*    always @(posedge inputRST) begin
        for (i = 0; i <= `SIZE; i = i+1) begin
            snakeX[i] = 320;
            snakeY[i] = 240;
        end
    end*/

    always @(posedge inputRST or posedge inputUpdateClk) begin
        if (inputRST) begin
            for (i = 0; i < `SIZE; i = i+1) begin
                snakeX[i] <= 320;
                snakeY[i] <= 240;
            end
        end else begin
            for (i = `SIZE-1; i > 0; i = i-1) begin
                snakeX[i] <= snakeX[i-1];
                snakeY[i] <= snakeY[i-1];
            end

            case (inputDir)
                5'b10000: snakeY[0] <= snakeY[0] - 10;  // UP
                5'b01000: snakeY[0] <= snakeY[0] + 10;  // DOWN
                5'b00100: snakeX[0] <= snakeX[0] - 10;  // LEFT
                5'b00010: snakeX[0] <= snakeX[0] + 10;  // RIGHT
            endcase
        end
    end

    generate
        genvar j;
        for (j=0; j<`SIZE; j=j+1) begin: stage
            assign outputSnakeX[10*j+:10] = snakeX[j];
            assign outputSnakeY[9*j+:9] = snakeY[j];
        end
    endgenerate

endmodule
