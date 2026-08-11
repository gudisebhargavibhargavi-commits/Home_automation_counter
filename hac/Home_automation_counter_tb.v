`timescale 1ns/1ps

module home_automation_counter_tb;

    reg clk;
    reg reset;
    reg person_in;
    reg person_out;

    wire [3:0] count;
    wire appliance_on;

    // Instantiate the design
    home_automation_counter uut (
        .clk(clk),
        .reset(reset),
        .person_in(person_in),
        .person_out(person_out),
        .count(count),
        .appliance_on(appliance_on)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin

        // Initialize signals
        clk = 0;
        reset = 1;
        person_in = 0;
        person_out = 0;

        // Reset
        #10;
        reset = 0;

        // Person enters
        #10;
        person_in = 1;
        #10;
        person_in = 0;

        // Second person enters
        #10;
        person_in = 1;
        #10;
        person_in = 0;

        // Person exits
        #10;
        person_out = 1;
        #10;
        person_out = 0;

        // Another person enters
        #10;
        person_in = 1;
        #10;
        person_in = 0;

        // Person exits
        #10;
        person_out = 1;
        #10;
        person_out = 0;

        // Last person exits
        #10;
        person_out = 1;
        #10;
        person_out = 0;

        #20;
        $finish;
    end

    // Display simulation values
    initial begin
        $monitor("Time=%0t | Reset=%b | In=%b | Out=%b | Count=%d | Appliance=%b",
                 $time, reset, person_in, person_out, count, appliance_on);
    end

endmodule