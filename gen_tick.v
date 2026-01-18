//=========================================================================
// Name & Email must be EXACTLY as in Gradescope roster!
// Name: Nathan Herrera Hernandez
// Email: nherr044@ucr.edu
// 
// Assignment name: Lab 01 
// Lab section: 
// TA: Allan Kmight
// 
// I hereby certify that I have not received assistance on this assignment,
// or used code, from ANY outside source other than the instruction team
// (apart from what was provided in the starter file).
//
//=========================================================================

module gen_tick # ( parameter SRC_FREQ = 5000, parameter TICK_FREQ = 1) (
    input src_clk,
    input enable,
    output tick
);

// Declare registers and wires here
reg tick_r;             //holds the current out of the value for the tick signal
integer count;          // count will track the num of clock cycles

initial begin       //intialize so the tick starts low and counter begins at 0
    tick_r = 0;
    count  = 0;
end

always @(posedge src_clk) begin
    // put your code for the multiplier here
    if (enable == 0) begin      //When not enabled please reset the counter and the force tick
        count  <= 0;
        tick_r <= 0;
    end else begin  //else when enables count the source clcok cycles
        if (count == (SRC_FREQ / (2*TICK_FREQ)) - 1) begin  //givees the half period if there then reset counter and give output
            count  <= 0;
            tick_r <= ~tick_r;   // on or off led
        end else begin
            count <= count + 1;     //keep counts going
        end 
    end
end

// Change this assign statement to the actual tick value
assign tick = tick_r; //chaneg tot tick val

endmodule
