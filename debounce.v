module debounce
(
    input  wire clk,
    input  wire rst,
    input  wire btn_in,
    output reg  btn_out
);

    reg [19:0] counter;
    reg btn_sync0;
    reg btn_sync1;

    //------------------------------------------
    // Synchronizer
    //------------------------------------------
    always @(posedge clk or posedge rst)
    begin
        if(rst)
        begin
            btn_sync0 <= 1'b0;
            btn_sync1 <= 1'b0;
        end
        else
        begin
            btn_sync0 <= btn_in;
            btn_sync1 <= btn_sync0;
        end
    end

    //------------------------------------------
    // Debounce Logic
    //------------------------------------------
    always @(posedge clk or posedge rst)
    begin
        if(rst)
        begin
            counter <= 20'd0;
            btn_out <= 1'b0;
        end
        else
        begin
            if(btn_sync1 == btn_out)
            begin
                counter <= 20'd0;
            end
            else
            begin
                counter <= counter + 1'b1;

                if(counter == 20'd999999)
                begin
                    btn_out <= btn_sync1;
                    counter <= 20'd0;
                end
            end
        end
    end

endmodule