// VER: independent literal expectations from blink_requirements.json (HALF_PERIOD = 4).
// Stimulus/checking only; this testbench must never be synthesized.
`timescale 1ns/1ps
`default_nettype none
module blink_tb;
    reg clk = 0, rst = 1;
    wire led;
    integer checks = 0;
    blink #(.HALF_PERIOD(4)) dut(.clk(clk), .rst(rst), .led(led));
    always #5 clk = ~clk;

    task check_cycle(input reset_value, input expected);
        begin
            @(negedge clk);
            rst = reset_value;
            @(posedge clk);
            #1;
            if (led !== expected) $fatal(1, "led mismatch check=%0d expected=%0b actual=%0b", checks, expected, led);
            checks = checks + 1;
        end
    endtask

    initial begin
        $dumpfile("trace.vcd"); $dumpvars(0, blink_tb);
        check_cycle(1, 0);                                         // e1 reset
        check_cycle(0, 0); check_cycle(0, 0); check_cycle(0, 0);   // e2-e4
        check_cycle(0, 1);                                         // e5: fourth enabled edge toggles
        check_cycle(0, 1); check_cycle(0, 1); check_cycle(0, 1);   // e6-e8
        check_cycle(0, 0);                                         // e9
        check_cycle(0, 0); check_cycle(0, 0); check_cycle(0, 0);   // e10-e12
        check_cycle(0, 1);                                         // e13
        check_cycle(1, 0);                                         // e14 reset mid-period
        check_cycle(0, 0); check_cycle(0, 0); check_cycle(0, 0);   // e15-e17
        check_cycle(0, 1);                                         // e18: full period restarts
        $display("FACTORY_PASS checks=%0d", checks);
        $finish;
    end
    initial begin #1000; $fatal(1, "watchdog timeout"); end
endmodule
`default_nettype wire
