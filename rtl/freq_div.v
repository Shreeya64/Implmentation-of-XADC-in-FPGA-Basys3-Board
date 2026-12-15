`timescale 1ns / 1ps

module freq_div
#(parameter TIME = 15)
    (
    input clk, rst,
    output nclk
    );
    reg [TIME:0] tclk;
    always @(posedge clk or posedge rst)
    begin
    if (rst)
            tclk<=0;
        else
            tclk<=tclk+1;
    end
    assign nclk=tclk[TIME];
endmodule
