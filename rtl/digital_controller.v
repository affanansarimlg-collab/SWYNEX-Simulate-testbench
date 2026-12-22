`timescale 1ns/1ps

module digital_controller (
    input  wire clk,
    input  wire reset,     // Active-high synchronous reset
    input  wire enable,    // Active-high enable
    input  wire input_a,
    input  wire input_b,
    output reg  out_y
);
    always @(posedge clk) begin
        if (reset) begin
            out_y <= 1'b0;
        end else if (enable) begin
            out_y <= input_a & input_b;
        end else begin
            out_y <= 1'b0;
        end
    end
endmodule