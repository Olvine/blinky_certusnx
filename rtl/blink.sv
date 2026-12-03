// SYN: LED toggle every HALF_PERIOD clock cycles; synchronous active-high reset.
// The simulation default is tiny; the board wrapper sets a real period.
`default_nettype none
module blink #(parameter int unsigned HALF_PERIOD = 4) (
    input  wire  clk, rst,
    output logic led
);
    localparam int unsigned W =
        (HALF_PERIOD > 2) ? $clog2(HALF_PERIOD) : 1;
    logic [W-1:0] count;
    always_ff @(posedge clk) begin
        if (rst) begin
            count <= '0;
            led   <= 1'b0;
        end else if (count == W'(HALF_PERIOD - 1)) begin
            count <= '0;
            led   <= ~led;
        end else begin
            count <= count + 1'b1;
        end
    end
endmodule
`default_nettype wire
