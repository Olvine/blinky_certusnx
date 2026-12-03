// DEP: Certus-NX Versa board wrapper for Radiant (LFD2NX-40-8BG256C).
// Pins from the board user guide FPGA-EB-02032: 25 MHz oscillator on F16,
// push button SW2 on J16 (low when pressed), LED_0 on B3 (lit when low).
`default_nettype none
module blink_certusnx (
    input  wire clk_25mhz,
    input  wire btn_n,    // Button: active low, asynchronous.
    output wire led0_n    // LED: active low.
);
    // Two-flop synchronizer: the core sees a clk-synchronous reset.
    logic [1:0] rst_sync = 2'b11;
    always_ff @(posedge clk_25mhz) rst_sync <= {rst_sync[0], ~btn_n};
    // 12,500,000 cycles at 25 MHz is 0.5 s: one blink per second.
    wire led;
    blink #(.HALF_PERIOD(12_500_000)) core (
        .clk(clk_25mhz), .rst(rst_sync[1]), .led(led));
    assign led0_n = ~led;
endmodule
`default_nettype wire
