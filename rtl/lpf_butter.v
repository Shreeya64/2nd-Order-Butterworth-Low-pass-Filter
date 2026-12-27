`timescale 1ns / 1ps
module lpf_butter
#(parameter b0=9598, b1=19195, b2=9598,
  parameter a1=0, a2=5622)
    (
    input clk,
    input rst, 
    input signed [15:0] xn, 
    output reg signed [15:0] yn
    );
    wire en;
    reg signed [15:0] xn1, xn2, yn1, yn2;
    wire signed [19:0] cal_scl;
    wire signed [33:0] cal;
    wire signed [33:0] cal_r;
    wire signed [15:0] y_unfil;
    
    tick #(.CYCLE(10)) u1 (
        .rst(rst),
        .clk(clk),
        .tick(en));
        
    assign cal= b0*xn + xn1*b1 + b2*xn2 - a1*yn1 - a2*yn2;
    assign cal_r= cal + 34'sd16384;
    assign cal_scl= cal_r>>>15;
    assign y_unfil= (cal_scl>20'sd32767) ? 16'sd32767 : (cal_scl < -20'sd32768) ? -16'sd32768 : cal_scl[15:0];
    
    always @(posedge clk)
    begin
    if (rst)
    begin
        xn1<=0;
        xn2<=0;
        yn1<=0;
        yn2<=0;
        yn<=0;
    end
    else if (en)
    begin
        xn1<=xn;
        xn2<=xn1;
        yn1<=y_unfil;
        yn2<=yn1;
        yn<=y_unfil;
    end
    end
endmodule