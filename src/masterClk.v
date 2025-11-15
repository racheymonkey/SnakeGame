`timescale 1ns / 1ps

module masterClk(
    input wire inputClock,
    output wire outputUpdate,
    output wire outputVGA
    );

    reg [16:0] q;

    reg updateClock;
    reg VGAclock;

    reg [32:0] updateCount;

    initial begin
        updateClock = 0;
        VGAclock = 0;
        updateCount = 0;
        q = 0;
    end

    always@(posedge inputClock)
    begin
        updateCount = updateCount + 1;
        if(updateCount == 24999999)
        begin
            updateClock = ~updateClock;
            updateCount = 0;
        end
    end

    always @(posedge inputClock)
    begin
            q <= q + 1;
    end

    assign outputVGA = q[1];
    assign outputUpdate = updateClock;
endmodule
