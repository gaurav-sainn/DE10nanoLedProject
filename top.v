module top
(
    input  wire CLOCK_50,
    input  wire RESET_N,
    input  wire BUTTON,

    output wire [2:0] LED
);

    //------------------------------------------
    // Active-High Reset
    //------------------------------------------

    wire rst;

    assign rst = ~RESET_N;

    //------------------------------------------
    // PLL Signals
    //------------------------------------------

    wire clk_125;
    wire pll_locked;

    //------------------------------------------
    // PLL Instance
    //------------------------------------------

    pll_125 pll_inst
    (
        .refclk   (CLOCK_50),
        .rst      (rst),
        .outclk_0 (clk_125),
        .locked   (pll_locked)
    );

    //------------------------------------------
    // Heartbeat Counter
    //------------------------------------------

    reg [31:0] blink_counter;

    always @(posedge clk_125 or posedge rst)
    begin
        if(rst)
            blink_counter <= 32'd0;
        else
            blink_counter <= blink_counter + 1'b1;
    end

    //------------------------------------------
    // Debouncer
    //------------------------------------------

    wire btn_clean;

    debounce u_debounce
    (
        .clk     (CLOCK_50),
        .rst     (rst),
        .btn_in  (BUTTON),
        .btn_out (btn_clean)
    );

    //------------------------------------------
    // Edge Detector
    //------------------------------------------

    reg btn_d;

    always @(posedge CLOCK_50 or posedge rst)
    begin
        if(rst)
            btn_d <= 1'b0;
        else
            btn_d <= btn_clean;
    end

    wire btn_click;

    assign btn_click = btn_clean & ~btn_d;

    //------------------------------------------
    // LED Toggle Logic
    //------------------------------------------

    reg led2_reg;

    /*
    always @(posedge CLOCK_50 or posedge rst)
    begin
        if(rst)
            led2_reg <= 1'b0;
        else if(btn_click)
            led2_reg <= ~led2_reg;
    end
    */

    //------------------------------------------
    // LED Connections
    //------------------------------------------

    assign LED[0] = blink_counter[26];

    assign LED[1] = rst;

    assign LED[2] = btn_clean;

endmodule