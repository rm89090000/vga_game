
//used to draw pixels and active regions


module vga_controller(
    input  clk,
    input  reset,
    output [9:0] hcount_o,
    output [9:0] vcount_o,
    output active_o,
    output Hsync_o,
    output Vsync_o,
    output frame_o
);

    wire end_horizontal;
    assign end_horizontal = (hcount_o == 10'd799);

    wire [9:0] horizontal_increment;
    assign horizontal_increment = hcount_o + 10'd1;

    wire [9:0] horizontal_zero;
    assign horizontal_zero = 10'd0;

    wire [9:0] horizontal_nextnum_val = ({10{end_horizontal}} & horizontal_zero);

    wire [9:0] horizontal_sel1 =({10{~end_horizontal}} & horizontal_increment);

    wire [9:0] horizontal_pre =  horizontal_nextnum_val | horizontal_sel1;

    wire [9:0] horizontal_next =
        horizontal_pre & {10{~reset}};

    FDRE #(.INIT(1'b0)) horizontal_flip_0 (.C(clk), .CE(1'b1), .R(1'b0), .D(horizontal_next[0]), .Q(hcount_o[0]));
    FDRE #(.INIT(1'b0)) horizontal_flip_1 (.C(clk), .CE(1'b1), .R(1'b0), .D(horizontal_next[1]), .Q(hcount_o[1]));
    FDRE #(.INIT(1'b0)) horizontal_flip_2 (.C(clk), .CE(1'b1), .R(1'b0), .D(horizontal_next[2]), .Q(hcount_o[2]));
    FDRE #(.INIT(1'b0)) horizontal_flip_3 (.C(clk), .CE(1'b1), .R(1'b0), .D(horizontal_next[3]), .Q(hcount_o[3]));
    FDRE #(.INIT(1'b0)) horizontal_flip_4 (.C(clk), .CE(1'b1), .R(1'b0), .D(horizontal_next[4]), .Q(hcount_o[4]));
    FDRE #(.INIT(1'b0)) horizontal_flip_5 (.C(clk), .CE(1'b1), .R(1'b0), .D(horizontal_next[5]), .Q(hcount_o[5]));
    FDRE #(.INIT(1'b0)) horizontal_flip_6 (.C(clk), .CE(1'b1), .R(1'b0), .D(horizontal_next[6]), .Q(hcount_o[6]));
    FDRE #(.INIT(1'b0)) horizontal_flip_7 (.C(clk), .CE(1'b1), .R(1'b0), .D(horizontal_next[7]), .Q(hcount_o[7]));
    FDRE #(.INIT(1'b0)) horizontal_flip_8 (.C(clk), .CE(1'b1), .R(1'b0), .D(horizontal_next[8]), .Q(hcount_o[8]));
    FDRE #(.INIT(1'b0)) horizontal_flip_9 (.C(clk), .CE(1'b1), .R(1'b0), .D(horizontal_next[9]), .Q(hcount_o[9]));

    wire end_vertical;
    assign end_vertical = (vcount_o == 10'd524);

    wire [9:0] vertical_increment;
    assign vertical_increment = vcount_o + 10'd1;

    wire [9:0] vertical_zero;
    assign vertical_zero = 10'd0;

    wire [9:0] vertical_update =
        ({10{end_vertical}} & vertical_zero) |
        ({10{~end_vertical}} & vertical_increment);

    wire [9:0] vertical_nextnum_val =
        ({10{end_horizontal}} & vertical_update);

    wire [9:0] vertical_sel1 =
        ({10{~end_horizontal}} & vcount_o);

    wire [9:0] vertical_pre =
        vertical_nextnum_val | vertical_sel1;

    wire [9:0] vertical_next =
        vertical_pre & {10{~reset}};

    FDRE #(.INIT(1'b0)) vertical_flip_0 (.C(clk), .CE(1'b1), .R(1'b0), .D(vertical_next[0]), .Q(vcount_o[0]));
    FDRE #(.INIT(1'b0)) vertical_flip_1 (.C(clk), .CE(1'b1), .R(1'b0), .D(vertical_next[1]), .Q(vcount_o[1]));
    FDRE #(.INIT(1'b0)) vertical_flip_2 (.C(clk), .CE(1'b1), .R(1'b0), .D(vertical_next[2]), .Q(vcount_o[2]));
    FDRE #(.INIT(1'b0)) vertical_flip_3 (.C(clk), .CE(1'b1), .R(1'b0), .D(vertical_next[3]), .Q(vcount_o[3]));
    FDRE #(.INIT(1'b0)) vertical_flip_4 (.C(clk), .CE(1'b1), .R(1'b0), .D(vertical_next[4]), .Q(vcount_o[4]));
    FDRE #(.INIT(1'b0)) vertical_flip_5 (.C(clk), .CE(1'b1), .R(1'b0), .D(vertical_next[5]), .Q(vcount_o[5]));
    FDRE #(.INIT(1'b0)) vertical_flip_6 (.C(clk), .CE(1'b1), .R(1'b0), .D(vertical_next[6]), .Q(vcount_o[6]));
    FDRE #(.INIT(1'b0)) vertical_flip_7 (.C(clk), .CE(1'b1), .R(1'b0), .D(vertical_next[7]), .Q(vcount_o[7]));
    FDRE #(.INIT(1'b0)) vertical_flip_8 (.C(clk), .CE(1'b1), .R(1'b0), .D(vertical_next[8]), .Q(vcount_o[8]));
    FDRE #(.INIT(1'b0)) vertical_flip_9 (.C(clk), .CE(1'b1), .R(1'b0), .D(vertical_next[9]), .Q(vcount_o[9]));
    wire active_h = (hcount_o < 10'd640);
    wire active_v = (vcount_o < 10'd480);
    assign active_o = active_h & active_v;

    wire hs_low = (hcount_o >= 10'd656) & (hcount_o < 10'd752);
    wire vs_low = (vcount_o >= 10'd490) & (vcount_o < 10'd492);

    assign Hsync_o = ~hs_low;
    assign Vsync_o = ~vs_low;

    assign frame_o = (hcount_o == 10'd0) & (vcount_o == 10'd0);

endmodule
