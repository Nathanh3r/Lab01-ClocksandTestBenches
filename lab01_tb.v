//=========================================================================
// Name & Email must be EXACTLY as in Gradescope roster!
// Name: Nathan Herrera
// Email: nherr044@ucr.edu
// 
// Assignment name: Lab 01
// Lab section: 
// TA: Allan Knight
// 
// I hereby certify that I have not received assistance on this assignment,
// or used code, from ANY outside source other than the instruction team
// (apart from what was provided in the starter file).
//
//=========================================================================

`timescale 1ns / 1ps

module lab01_tb;
    // Inputs
    reg clk;
    reg reset;

    // Outputs


    // -------------------------------------------------------
    // Setup output file for possible debugging uses
    // -------------------------------------------------------
    initial
    begin
        $dumpfile("lab01.vcd");
        $dumpvars(0);
    end

    // Declare wires for each unit under test
    wire tick_100_2;
    wire tick_100_5;
    wire tick_100_50;

    // -------------------------------------------------------
    // Instantiate at least 3 Units Under Test (UUTs)
    // -------------------------------------------------------
    //just copy and paste
    gen_tick #(.SRC_FREQ(100), .TICK_FREQ(2)) uut_100_2 (
        .src_clk(clk),
        .enable(1'b1) ,  
        .tick(tick_100_2)
    );
    gen_tick #(.SRC_FREQ(100), .TICK_FREQ(5)) uut_100_5 (
    .src_clk(clk),
    .enable(1'b1),
    .tick(tick_100_5)
    );

    gen_tick #(.SRC_FREQ(100), .TICK_FREQ(50)) uut_100_50 (
    .src_clk(clk),
    .enable(1'b1),
    .tick(tick_100_50)
    );

    // -------------------------------------------------------
    // Instantiate at least 2 more units here 
    // -------------------------------------------------------

    initial begin 
    
        clk = 0; reset = 1; #50; 
        clk = 1; reset = 1; #50; 
        clk = 0; reset = 0; #50; 
        clk = 1; reset = 0; #50; 
         
        forever begin 
            clk = ~clk; #50; 
        end 
    end 
    
    integer totalTests = 0;
    integer failedTests = 0;

    integer count = 0;
    integer high_count = 0;
    reg last_tick = 0;
    integer transition_count = 0;

    initial begin // Test suite
        // Reset
        @(negedge reset); // Wait for reset to be released (from another initial block)
        @(posedge clk);   // Wait for first clock out of reset 
        #10; // Wait 10 cycles 

        // Initial test cases
        // ---------------------------------------------
        // Testing Source clock 100Hz, Tick 2Hz 
        // --------------------------------------------- 
        $write("Test Source clock 100Hz, Tick 2Hz ... ");
        totalTests = totalTests + 1;
        while(count < 1000) begin
            @(posedge clk);
            if (last_tick == 0 & tick_100_2 != last_tick) begin
                transition_count <= transition_count + 1;
            end
            count = count + 1;
            if (tick_100_2 == 1) begin
                high_count <= high_count + 1;
            end
            last_tick <= tick_100_2;
        end

        if (high_count == 500 & transition_count == 20) begin
            $display("PASSED");
        end else begin
            $display("FAILED");
            failedTests = failedTests + 1;
        end
        $display("Load (%d/%d): %0.2f", high_count, count, 1.0 * high_count / count);
        $display("Transition count: %d", transition_count);
        

        last_tick = 0;
        transition_count = 0;
        count = 0;
        high_count = 0;
        
        //reinitial for each test ^^
		// Add more tests here

        //Test 2 :testing source clock 100hz  tick 5 hz
        $write("Test source clock 100Hz, Tick 5hz"); //label for test 2 
        totalTests <= totalTests +1;        //add test to count

        while( count < 1000) begin  //run for 100 clk cycles
        @(posedge clk); //using posedge for this class
        if(last_tick == 0  & tick_100_5 != last_tick) begin //if the prev tick was 0 and the current is diff then we count the transition
            transition_count <= transition_count + 1 ;  //tick the transition
        end 
        count = count +1;   //count goes up 1 
        if ( tick_100_5 == 1) begin    
            high_count <= high_count +1;    //coutnt he high cycles
        end 
        last_tick <= tick_100_5;    //keep current tick for next loop
    end 
    if ( high_count == 500 & transition_count == 50) begin // we should expect for 5hz that highcount = 500 and that transition count should be 50
        $display("PASSED"); //if true then we pass 
    end else begin 
        $display("FAILED"); //not then fail 
        failedTests = failedTests +1;   //tick the fail counter
    end 
    //print findings
    $display("load (%d/%d) : %0.2f", high_count , count , 1.0 * high_count / count); 
    $display("Transition count: %d", transition_count);

        // Re-initialize counters for each test
        last_tick = 0;
        transition_count = 0;
        count = 0;
        high_count = 0;

        //Test 3: testting source clock 100hz tick 50hz
        
        $write("Test source clock 100HZ, tick 50hz "); //label test 3 
        totalTests = totalTests + 1 ;   //adding test to counter

        while(count < 1000)begin
        @(posedge clk);     
        if(last_tick == 0 & tick_100_50 != last_tick)begin  //see if transition
            transition_count <= transition_count + 1;   //count the transitions
        end 
        count = count+1;        //increment count 
        if (tick_100_50 ==1) begin  
            high_count <= high_count+1;//count the highs 
        end
        last_tick <= tick_100_50; //new tick for the next part 
    end 

    if( high_count == 500 & transition_count == 500) begin //we want 50hz so transiition count is 500 and high count if 500
        $display("PASSED"); // if not both fail
    end else begin  
        $display("FAILED"); //fail
        failedTests = failedTests + 1; //tick fail
    end
    $display("Load (%d/%d): %0.2f", high_count, count, 1.0 * high_count / count); //print findings
    $display("Transition count: %d", transition_count);
        
        //reset 
        last_tick = 0;
        transition_count = 0;
        count = 0;
        high_count = 0;
        // Copy the test case above at least 2 more times to test each unit under test
        // Be sure to change the expected counts to match the configuration of the UUT

        $finish;
    end
endmodule