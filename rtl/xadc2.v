`timescale 1ns / 1ps

module xadc2(
    input clk, rst,
    input vp6, vn6,
    output [6:0] seg,
    output dp,
    output [3:0] an
    );
    reg [11:0] adc_val;
    wire drdy, en, bcd_ready;
    reg drdy_d;
    reg [15:0] bcd_latched;
    wire [15:0] data;
    wire [15:0] bcd_data;
    xadc_wiz_0 X1(
          .daddr_in(7'h16),            // Address bus for the dynamic reconfiguration port
          .dclk_in(clk),             // Clock input for the dynamic reconfiguration port
          .den_in(en),              // Enable Signal for the dynamic reconfiguration port
          .di_in(16'h0000),               // Input data bus for the dynamic reconfiguration port
          .dwe_in(1'b0),              // Write Enable for the dynamic reconfiguration port
          .reset_in(rst),            // Reset signal for the System Monitor control logic
          .vauxp6(vp6),              // Auxiliary channel 6
          .vauxn6(vn6),
          .busy_out(),            // ADC Busy signal
          .channel_out(),         // Channel Selection Outputs
          .do_out(data),              // Output data bus for dynamic reconfiguration port
          .drdy_out(drdy),            // Data ready signal for the dynamic reconfiguration port
          .eoc_out(en),             // End of Conversion Signal
          .eos_out(),             // End of Sequence Signal
          .ot_out(),              // Over-Temperature alarm output
          .vccaux_alarm_out(),    // VCCAUX-sensor alarm output
          .vccint_alarm_out(),    //  VCCINT-sensor alarm output
          .user_temp_alarm_out(), // Temperature-sensor alarm output
          .alarm_out(),
          .vp_in(1'b0),
          .vn_in(1'b0));
    always @(posedge clk)
    begin
        drdy_d<=drdy;
        if (drdy)
            adc_val<=data[15:4];
    end
    always @(posedge clk)
    begin
        if (rst) 
            bcd_latched <= 0;
        else if (bcd_ready) 
            bcd_latched <= bcd_data;
    end
    BCD X2(
        .datain(adc_val),
        .clk(clk),
        .reset(rst),
        .start(drdy_d),
        .bcd(bcd_data),
        .ready(bcd_ready));
    seg_7 X3(
        .rst(rst),
        .datain(bcd_latched),
        .seg(seg),
        .an(an),
        .dp(dp),
        .clk(clk));
    ila_0 X4(
        .clk(clk),
        .probe0(rst),
        .probe1(adc_val),
        .probe2(bcd_latched));
endmodule
