`timescale 1ns/1ps

module tb_digital_controller_sim;
    reg clk;
    reg reset;
    reg enable;
    reg input_a;
    reg input_b;
    wire out_y;

    digital_controller dut (
        .clk(clk),
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .out_y(out_y)
    );

    initial clk = 1'b0;
    always #5 clk = ~clk;

    integer i, pass_cnt, fail_cnt;
    reg [3:0] vec;
    reg exp_y;

    initial begin
        pass_cnt = 0;
        fail_cnt = 0;
        $dumpfile("evidence/sim_testbench.vcd");
        $dumpvars(0, tb_digital_controller_sim);

        reset = 1'b1; enable = 1'b0; input_a = 1'b0; input_b = 1'b0;
        @(posedge clk); #1;
        $display("RST | exp=0 obs=%b", out_y);

        for (i = 0; i < 16; i = i + 1) begin
            vec = i[3:0];
            reset = vec[3]; enable = vec[2]; input_a = vec[1]; input_b = vec[0];
            exp_y = (!reset && enable) ? (input_a & input_b) : 1'b0;
            @(posedge clk); #1;
            if (out_y === exp_y) begin
                pass_cnt = pass_cnt + 1;
                $display("T%02d | PASS | exp=%b obs=%b", i + 1, exp_y, out_y);
            end else begin
                fail_cnt = fail_cnt + 1;
                $display("T%02d | FAIL | exp=%b obs=%b", i + 1, exp_y, out_y);
            end
        end

        $display("SUMMARY | PASS=%0d FAIL=%0d", pass_cnt, fail_cnt);
        $finish;
    end
endmodule
