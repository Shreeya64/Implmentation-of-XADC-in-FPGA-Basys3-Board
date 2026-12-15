`timescale 1ns / 1ps

module BCD 
#(parameter IDLE=0, SETUP=1, ADD=2, SHIFT=3, DONE=4)
    (
    input [11:0] datain,
    input clk, reset, start,
    output [15:0] bcd,
    output ready
    );
    reg [2:0] ps, ns;
    reg [11:0] vdata_bin;
    reg [27:0] bcd_data;
    reg [3:0] shift_count;

    // state register
    always @(posedge clk)
        if (reset) ps <= IDLE;
        else       ps <= ns;

    // next-state logic 
    always @(*) begin
        ns = ps;
        case (ps)
            IDLE:  ns=(start) ? SETUP : IDLE;  
            SETUP: ns = ADD;
            ADD:   ns = SHIFT;
            SHIFT: ns = (shift_count == 11) ? DONE : ADD;
            DONE:  ns = IDLE;
            default: ns = IDLE;
        endcase
    end

    // datapath
    always @(posedge clk) begin
        if (reset) begin
            vdata_bin   <= 0;
            bcd_data    <= 0;
            shift_count <= 0;
        end else case (ps)
            IDLE: if (start) 
                  vdata_bin <= datain;
            SETUP:begin
                  bcd_data<=({16'b0, vdata_bin}*1000)>>12; //changing binary data to decimal milivolts
                  shift_count <= 0;
                  end
            ADD:  begin
                  if (bcd_data[15:12] > 4) 
                      bcd_data[15:12] <= bcd_data[15:12] + 3;
                  if (bcd_data[19:16] > 4) 
                      bcd_data[19:16] <= bcd_data[19:16] + 3;
                  if (bcd_data[23:20] > 4) 
                      bcd_data[23:20] <= bcd_data[23:20] + 3;
                  if (bcd_data[27:24] > 4) 
                      bcd_data[27:24] <= bcd_data[27:24] + 3;
                  end
            SHIFT:begin
                  bcd_data<= bcd_data<<1;
                  shift_count <= shift_count + 1;
                  end
        endcase
    end

    assign bcd = bcd_data[27:12];
    assign ready = (ps == DONE);   
endmodule