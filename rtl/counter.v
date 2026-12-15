`timescale 1ns / 1ps

module counter2bit
    (
    input clk, rst, 
    output reg [1:0] cout
    );
    always @(posedge clk or posedge rst)
    begin
        if (rst)
            cout<=3'b0;
        else
            cout<=cout+1;    
    end
endmodule
