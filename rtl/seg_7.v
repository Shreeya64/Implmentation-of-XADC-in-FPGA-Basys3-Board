`timescale 1ns / 1ps

module seg_7
#(parameter TIME=15)
    (
    input rst, clk,
    input [15:0]datain,
    output reg dp,
    output reg [6:0] seg,
    output reg [3:0] an
    );
    wire obv_clk;
    reg [3:0] number;
    wire [1:0] count;
    freq_div #(.TIME(TIME)) T1(
        .rst(rst),
        .nclk(obv_clk),
        .clk(clk)
        );
    counter2bit C1(
        .clk(obv_clk),
        .cout(count),
        .rst(rst)
        );
    always @(*)
    begin
        if(rst)
        begin
            an=4'b1111;
            dp=1;
            number=0;
        end
        else
        begin
        case(count)
        2'b00:begin
               an=4'b0111;
               number=datain[15:12];
               dp=0;
               end
        2'b01:begin
               an=4'b1011;
               number=datain[11:8];
               dp=1;
               end
        2'b10:begin
               an=4'b1101;
               number=datain[7:4];
               dp=1;
               end
        2'b11:begin
               an=4'b1110;
               number=datain[3:0];
               dp=1;
               end 
        endcase 
        end   
    end
    always @(*)
    begin
        case (number)
        4'd0: seg=7'b1000000;
        4'd1: seg=7'b1111001;
        4'd2: seg=7'b0100100;
        4'd3: seg=7'b0110000;
        4'd4: seg=7'b0011001;
        4'd5: seg=7'b0010010;
        4'd6: seg=7'b0000010;
        4'd7: seg=7'b1111000;
        4'd8: seg=7'b0000000;
        4'd9: seg=7'b0010000;
        default: seg=7'b1111111;
        endcase
    end
endmodule
