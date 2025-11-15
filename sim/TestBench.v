`timescale 1ns / 1ps

module db_tb;
    reg inBtn;
    reg inputClock;
    wire outputDB;

    db test_instance (
        .inBtn(inBtn), 
        .inputClock(inputClock), 
        .outputDB(outputDB)
    );

    always #1 inputClock = ~inputClock;

    initial begin
        inBtn = 0;
        inputClock = 0;

        #100;

        inBtn = 1;
        #5
        inBtn = 0;
        #5
        inBtn = 1;
        #280000
        inBtn = 0;
        #280000
        $finish;
    end

endmodule

module test_foodBehavior;

	reg inputUpdateClk;
	reg inputRST;
	reg inputNonDeath;
	wire [7:0] outputSize;
	wire [9:0] outputFoodX;
	wire [8:0] outputFoodY;

	foodBehavior test_instance (
		.inputUpdateClk(inputUpdateClk), 
		.inputRST(inputRST), 
		.inputNonDeath(inputNonDeath), 
		.outputSize(outputSize), 
		.outputFoodX(outputFoodX), 
		.outputFoodY(outputFoodY)
	);
    
    always #1 inputUpdateClk = ~ inputUpdateClk;

	initial begin
		inputUpdateClk = 0;
		inputRST = 1;
		inputNonDeath = 0;

		#100;
        inputRST=0;
        
        #100;
        inputNonDeath=1;
        
        #10;
        inputNonDeath=0;
        #1000;
        $finish;

	end
      
endmodule

module test_collisionBehavior;

	reg [9:0] inputX;
	reg [8:0] inputY;
	reg [159:0] inputXSnake;
	reg [143:0] inputYSnake;
	reg [7:0] inputSize;
	reg [9:0] inputFoodX;
	reg [8:0] inputFoodY;
	wire outputSnake;
	wire outputFood;
	wire outputBoundaries;
	wire outputDeath;
	wire outputNonDeath;
	wire outputExitBounds;

	collisionBehavior test_instance (
		.inputX(inputX), 
		.inputY(inputY), 
		.inputXSnake(inputXSnake), 
		.inputYSnake(inputYSnake), 
		.inputSize(inputSize), 
		.inputFoodX(inputFoodX), 
		.inputFoodY(inputFoodY), 
		.outputSnake(outputSnake), 
		.outputFood(outputFood), 
		.outputBoundaries(outputBoundaries), 
		.outputDeath(outputDeath), 
		.outputNonDeath(outputNonDeath), 
		.outputExitBounds(outputExitBounds)
	);

	initial begin
		inputX = 0;
		inputY = 0;
		inputXSnake = 200;
		inputYSnake = 200;
		inputSize = 1;
		inputFoodX = 100;
		inputFoodY = 100;

		#10;
        
		inputX = 100;
		inputY = 100;
        #10;

		inputX = 200;
		inputY = 200;
        #10;
        
        inputX = 0;
		inputY = 0;
        #10;
        
        inputX = 150;
		inputY = 150;
        #10;

        $finish;
	end
      
endmodule

module test_dirBehavior;

	reg inputUpButton;
	reg inputDownButton;
	reg inputLeftButton;
	reg inputRightButton;
	reg inputResetButton;
	wire [4:0] outputDir;

	dirBehavior test_instance (
		.inputUpButton(inputUpButton), 
		.inputDownButton(inputDownButton), 
		.inputLeftButton(inputLeftButton), 
		.inputRightButton(inputRightButton), 
		.inputResetButton(inputResetButton), 
		.outputDir(outputDir)
	);

	initial begin
		inputUpButton = 0;
		inputDownButton = 0;
		inputLeftButton = 0;
		inputRightButton = 0;
		inputResetButton = 1;

		#10;
        inputResetButton = 0;
        
        inputUpButton = 1;
        #10
        inputUpButton = 0;
        
        inputDownButton = 1;
        #10
        inputDownButton = 0;
        
        inputRightButton = 1;
        #10
        inputRightButton = 0;
        
        inputLeftButton = 1;
        #10
        inputLeftButton = 0;
        
        #20
        $finish;
	end
      
endmodule

module test_pixel;

	reg inputRST;
	reg inputSnake;
	reg inputFood;
	reg inputBoundaries;
	reg inputDeath;
	reg inputExitBounds;
	wire [2:0] vgaRed;
	wire [2:0] vgaGreen;
	wire [1:0] vgaBlue;

	pixelBehavior test_instance (
		.inputRST(inputRST), 
		.inputSnake(inputSnake), 
		.inputFood(inputFood), 
		.inputBoundaries(inputBoundaries), 
		.inputDeath(inputDeath), 
		.inputExitBounds(inputExitBounds), 
		.vgaRed(vgaRed), 
		.vgaGreen(vgaGreen), 
		.vgaBlue(vgaBlue)
	);

	initial begin
		inputRST = 1;
		inputSnake = 0;
		inputFood = 0;
		inputBoundaries = 0;
		inputDeath = 0;
		inputExitBounds = 0;

		#100;
        inputRST = 0;
        
        #100;
        inputSnake = 1;
		inputFood = 0;
		inputBoundaries = 0;
		inputDeath = 0;
		inputExitBounds = 0;
        
        #100;
        inputSnake = 0;
		inputFood = 1;
		inputBoundaries = 0;
		inputDeath = 0;
		inputExitBounds = 0;
        
        #100;
        inputSnake = 0;
		inputFood = 0;
		inputBoundaries = 1;
		inputDeath = 0;
		inputExitBounds = 0;
        
        #100;
        inputSnake = 0;
		inputFood = 0;
		inputBoundaries = 0;
		inputDeath = 0;
		inputExitBounds = 1;
        
        #100;
        inputDeath = 1;
        
        #100
        inputSnake = 1;
		inputFood = 0;
		inputBoundaries = 0;
		inputDeath = 0;
		inputExitBounds = 0;
        
        #100;
        inputSnake = 0;
		inputFood = 0;
		inputBoundaries = 0;
		inputDeath = 0;
		inputExitBounds = 1;
        
        #100;
        $finish;

	end
      
endmodule

module test_snake;

	reg inputClock;
	reg inputUpButton;
	reg inputDownButton;
	reg inputLeftButton;
	reg inputRightButton;
	reg inputResetButton;
	wire [2:0] vgaRed;
	wire [2:0] vgaGreen;
	wire [1:0] vgaBlue;
	wire h_sync;
	wire v_sync;

	SnakeGame test_instance (
		.inputClock(inputClock), 
		.inputUpButton(inputUpButton), 
		.inputDownButton(inputDownButton), 
		.inputLeftButton(inputLeftButton), 
		.inputRightButton(inputRightButton), 
		.inputResetButton(inputResetButton), 
		.vgaRed(vgaRed), 
		.vgaGreen(vgaGreen), 
		.vgaBlue(vgaBlue), 
		.h_sync(h_sync), 
		.v_sync(v_sync)
	);
    
    always #5 inputClock = ~inputClock;

	initial begin
		inputClock = 0;
		inputUpButton = 0;
		inputDownButton = 0;
		inputLeftButton = 0;
		inputRightButton = 0;
		inputResetButton = 1;

		#100;
        inputResetButton = 0;
	end
      
endmodule

module test_snakeBehavior;

	reg inputUpdateClk;
	reg inputRST;
	reg [4:0] inputDir;

	wire [2549:0] outputSnakeX;
	wire [2294:0] outputSnakeY;

	snakeBehavior test_instance (
		.inputUpdateClk(inputUpdateClk), 
		.inputRST(inputRST), 
		.inputDir(inputDir), 
		.outputSnakeX(outputSnakeX), 
		.outputSnakeY(outputSnakeY)
	);
    
    always #1 inputUpdateClk = ~inputUpdateClk;

	initial begin
        inputUpdateClk = 0;
		inputRST = 1;
		inputDir = 0;

		#100;
        
        inputRST = 0;
        
        #1000;
        
        inputDir = 5'b00010;
        
        #1000;
        
        inputDir = 5'b10000;
        
        #1000;
        
        inputDir = 5'b01000;
        
        #1000;
        
        inputDir = 5'b00100;
        
        #1000;
        $finish;

	end
      
endmodule

module test_controlVGA;

	reg inputVGA;
	reg inputRST;
	wire [9:0] outputX;
	wire [8:0] outputY;
	wire h_sync;
	wire v_sync;

	controlVGA test_instance (
		.inputVGA(inputVGA), 
		.inputRST(inputRST), 
		.outputX(outputX), 
		.outputY(outputY), 
		.h_sync(h_sync), 
		.v_sync(v_sync)
	);
    
    always #1 inputVGA = ~ inputVGA;

	initial begin
		inputRST = 1;
        inputVGA = 0;
		#100;
        
        inputRST = 0;
        
        #10000
        
        $finish;
	end
      
endmodule
