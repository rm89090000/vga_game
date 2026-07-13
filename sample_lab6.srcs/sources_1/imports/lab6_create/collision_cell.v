module collision_cell(
    input  [9:0] slug_horizontal,
    input  [9:0] slug_vertical,
    input  [9:0] train_x,
    input  [9:0] train_y,
    input  [9:0] train_h,
    input        hover_ok,
    output       crash
);

wire [9:0] slughorizontal_1 = slug_horizontal;
wire [9:0] slughorizontal_2 = slug_horizontal + 10'd15;

wire [9:0] slugvertical_1   = slug_vertical;
wire [9:0] slugvertical_2   = slug_vertical + 10'd15;

wire [9:0] trainhorizontal_1 = train_x;
wire [9:0] trainhorizontal_2 = train_x + 10'd59;

wire [9:0] trainvertical_1   = train_y;
wire [9:0] trainvertical_2   = train_y + train_h;

wire hit_x = (slughorizontal_1 < trainhorizontal_2) &
             (slughorizontal_2 > trainhorizontal_1);

wire hit_y = (slugvertical_1 < trainvertical_2) &
             (slugvertical_2 > trainvertical_1);

wire hit = hit_x & hit_y;

assign crash = hit & ~hover_ok;

endmodule
