// Home Automation Counter
// Counts the number of people/devices detected
// and generates an automation control signal.

module home_automation_counter (
    input  wire       clk,
    input  wire       reset,
    input  wire       person_in,
    input  wire       person_out,
    output reg [3:0]  count,
    output wire       appliance_on
);

    // Counter logic
    always @(posedge clk or posedge reset) begin
        if (reset)
            count <= 4'b0000;
        else begin
            case ({person_in, person_out})

                2'b10: begin
                    // Person enters
                    if (count < 4'b1111)
                        count <= count + 1'b1;
                end

                2'b01: begin
                    // Person exits
                    if (count > 4'b0000)
                        count <= count - 1'b1;
                end

                default: begin
                    count <= count;
                end

            endcase
        end
    end

    // Appliance is ON when at least one person is present
    assign appliance_on = (count != 4'b0000);

endmodule