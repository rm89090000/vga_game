module top(
    input clkin,
    input btnC,
    input btnL,
    input btnR,
    input btnU,
    input btnD,
    input [4:0] sw,
    output Hsync,
    output Vsync,
    output [3:0] vgaRed,
    output [3:0] vgaGreen,
    output [3:0] vgaBlue,
    output [6:0] seg,
    output [3:0] an
);

wire clk;



wire digsel_unused;


wire game_over_q;


labVGA_clks clkmod(
    .clkin(clkin),
    .greset(1'b0),
    .clk(clk),
    .digsel(digsel_unused)
);




wire [15:0] increment_counter;
wire [15:0] incrementcounter_next;

assign incrementcounter_next[0]  = ~increment_counter[0];
assign incrementcounter_next[1]  = increment_counter[1] ^ increment_counter[0];
assign incrementcounter_next[2]  = increment_counter[2] ^ (&increment_counter[1:0]);
assign incrementcounter_next[3]  = increment_counter[3] ^ (&increment_counter[2:0]);
assign incrementcounter_next[4]  = increment_counter[4] ^ (&increment_counter[3:0]);
assign incrementcounter_next[5]  = increment_counter[5] ^ (&increment_counter[4:0]);
assign incrementcounter_next[6]  = increment_counter[6] ^ (&increment_counter[5:0]);
assign incrementcounter_next[7]  = increment_counter[7] ^ (&increment_counter[6:0]);
assign incrementcounter_next[8]  = increment_counter[8] ^ (&increment_counter[7:0]);
assign incrementcounter_next[9]  = increment_counter[9] ^ (&increment_counter[8:0]);
assign incrementcounter_next[10] = increment_counter[10] ^ (&increment_counter[9:0]);
assign incrementcounter_next[11] = increment_counter[11] ^ (&increment_counter[10:0]);
assign incrementcounter_next[12] = increment_counter[12] ^ (&increment_counter[11:0]);
assign incrementcounter_next[13] = increment_counter[13] ^ (&increment_counter[12:0]);
assign incrementcounter_next[14] = increment_counter[14] ^ (&increment_counter[13:0]);
assign incrementcounter_next[15] = increment_counter[15] ^ (&increment_counter[14:0]);

FDRE #(.INIT(0)) flips0  (.C(clk), .CE(1'b1), .R(1'b0), .D(incrementcounter_next[0]),  .Q(increment_counter[0]));
FDRE #(.INIT(0)) flips1  (.C(clk), .CE(1'b1), .R(1'b0), .D(incrementcounter_next[1]),  .Q(increment_counter[1]));
FDRE #(.INIT(0)) flips2  (.C(clk), .CE(1'b1), .R(1'b0), .D(incrementcounter_next[2]),  .Q(increment_counter[2]));
FDRE #(.INIT(0)) flips3  (.C(clk), .CE(1'b1), .R(1'b0), .D(incrementcounter_next[3]),  .Q(increment_counter[3]));
FDRE #(.INIT(0)) flips4  (.C(clk), .CE(1'b1), .R(1'b0), .D(incrementcounter_next[4]),  .Q(increment_counter[4]));
FDRE #(.INIT(0)) flips5  (.C(clk), .CE(1'b1), .R(1'b0), .D(incrementcounter_next[5]),  .Q(increment_counter[5]));
FDRE #(.INIT(0)) flips6  (.C(clk), .CE(1'b1), .R(1'b0), .D(incrementcounter_next[6]),  .Q(increment_counter[6]));
FDRE #(.INIT(0)) flips7  (.C(clk), .CE(1'b1), .R(1'b0), .D(incrementcounter_next[7]),  .Q(increment_counter[7]));
FDRE #(.INIT(0)) flips8  (.C(clk), .CE(1'b1), .R(1'b0), .D(incrementcounter_next[8]),  .Q(increment_counter[8]));
FDRE #(.INIT(0)) flips9  (.C(clk), .CE(1'b1), .R(1'b0), .D(incrementcounter_next[9]),  .Q(increment_counter[9]));
FDRE #(.INIT(0)) flips10 (.C(clk), .CE(1'b1), .R(1'b0), .D(incrementcounter_next[10]), .Q(increment_counter[10]));
FDRE #(.INIT(0)) flips11 (.C(clk), .CE(1'b1), .R(1'b0), .D(incrementcounter_next[11]), .Q(increment_counter[11]));
FDRE #(.INIT(0)) flips12 (.C(clk), .CE(1'b1), .R(1'b0), .D(incrementcounter_next[12]), .Q(increment_counter[12]));
FDRE #(.INIT(0)) flips13 (.C(clk), .CE(1'b1), .R(1'b0), .D(incrementcounter_next[13]), .Q(increment_counter[13]));
FDRE #(.INIT(0)) flips14 (.C(clk), .CE(1'b1), .R(1'b0), .D(incrementcounter_next[14]), .Q(increment_counter[14]));
FDRE #(.INIT(0)) flips15 (.C(clk), .CE(1'b1), .R(1'b0), .D(incrementcounter_next[15]), .Q(increment_counter[15]));


wire digsel = increment_counter[15];







wire [9:0] hcount, vcount;
wire active, frame;

vga_controller vc(
    .clk(clk),
    .reset(1'b0),
    .hcount_o(hcount),
    .vcount_o(vcount),
    .active_o(active),
    .Hsync_o(Hsync),
    .Vsync_o(Vsync),
    .frame_o(frame)
);




wire L1, R1, U1, C1, D1;
wire btnL_s, btnR_s, btnU_s, btnC_s, btnD_s;
wire reset_s = btnD_s;


FDRE #(.INIT(0)) sl1 (.C(clk), .CE(1'b1), .R(reset_s), .D(btnL), .Q(L1));
FDRE #(.INIT(0)) sl2 (.C(clk), .CE(1'b1), .R(reset_s), .D(L1),   .Q(btnL_s));

FDRE #(.INIT(0)) sr1 (.C(clk), .CE(1'b1), .R(reset_s), .D(btnR), .Q(R1));
FDRE #(.INIT(0)) sr2 (.C(clk), .CE(1'b1), .R(reset_s), .D(R1),   .Q(btnR_s));

FDRE #(.INIT(0)) su1 (.C(clk), .CE(1'b1), .R(reset_s), .D(btnU), .Q(U1));
FDRE #(.INIT(0)) su2 (.C(clk), .CE(1'b1), .R(reset_s), .D(U1),   .Q(btnU_s));

FDRE #(.INIT(0)) srec1 (.C(clk), .CE(1'b1), .R(reset_s), .D(btnC), .Q(C1));
FDRE #(.INIT(0)) srec2 (.C(clk), .CE(1'b1), .R(reset_s), .D(C1),   .Q(btnC_s));

FDRE #(.INIT(0)) sbtd1 (.C(clk), .CE(1'b1), .R(reset_s), .D(btnD), .Q(D1));
FDRE #(.INIT(0)) sbtd2 (.C(clk), .CE(1'b1), .R(reset_s), .D(D1),   .Q(btnD_s));


wire por_done;
wire [4:0] por_count, por_count_next;

assign por_count_next =({5{~por_done & frame}} & (por_count + 5'd1)) | ({5{ por_done | ~frame}} & por_count);

assign por_done = (por_count == 5'd16);

FDRE #(.INIT(0)) por0 (.C(clk), .CE(1'b1), .R(reset_s), .D(por_count_next[0]), .Q(por_count[0]));
FDRE #(.INIT(0)) por1 (.C(clk), .CE(1'b1), .R(reset_s), .D(por_count_next[1]), .Q(por_count[1]));
FDRE #(.INIT(0)) por2 (.C(clk), .CE(1'b1), .R(reset_s), .D(por_count_next[2]), .Q(por_count[2]));
FDRE #(.INIT(0)) por3 (.C(clk), .CE(1'b1), .R(reset_s), .D(por_count_next[3]), .Q(por_count[3]));
FDRE #(.INIT(0)) por4 (.C(clk), .CE(1'b1), .R(reset_s), .D(por_count_next[4]), .Q(por_count[4]));


//add a stabilizer after reset 
wire [2:0] stab_q;
wire [2:0] stab_next = stab_q + 3'd1;
wire stab_done = (stab_q == 3'd5);

FDRE #(.INIT(0)) st0 (.C(clk), .CE(frame), .R(reset_s), .D(stab_next[0]), .Q(stab_q[0]));
FDRE #(.INIT(0)) st1 (.C(clk), .CE(frame), .R(reset_s), .D(stab_next[1]), .Q(stab_q[1]));
FDRE #(.INIT(0)) st2 (.C(clk), .CE(frame), .R(reset_s), .D(stab_next[2]), .Q(stab_q[2]));

//add a col delay
wire [5:0] col_delay_q;

wire col_delay_done = (col_delay_q == 6'd20);

wire [5:0] col_delay_next =
    ({6{start_q & ~col_delay_done}} & (col_delay_q + 6'd1)) |
    ({6{~(start_q & ~col_delay_done)}} & col_delay_q);

FDRE #(.INIT(0)) cd0 (.C(clk), .CE(frame), .R(reset_s), .D(col_delay_next[0]), .Q(col_delay_q[0]));
FDRE #(.INIT(0)) cd1 (.C(clk), .CE(frame), .R(reset_s), .D(col_delay_next[1]), .Q(col_delay_q[1]));
FDRE #(.INIT(0)) cd2 (.C(clk), .CE(frame), .R(reset_s), .D(col_delay_next[2]), .Q(col_delay_q[2]));
FDRE #(.INIT(0)) cd3 (.C(clk), .CE(frame), .R(reset_s), .D(col_delay_next[3]), .Q(col_delay_q[3]));
FDRE #(.INIT(0)) cd4 (.C(clk), .CE(frame), .R(reset_s), .D(col_delay_next[4]), .Q(col_delay_q[4]));
FDRE #(.INIT(0)) cd5 (.C(clk), .CE(frame), .R(reset_s), .D(col_delay_next[5]), .Q(col_delay_q[5]));



wire safe_for_collisions =
      start_q & stab_done & ~freeze;




wire stable_q;
wire stable_d = stable_q | safe_for_collisions;


FDRE #(.INIT(0)) stable_ff(
    .C(clk), .CE(1'b1), .R(reset_s),
    .D(stable_d), .Q(stable_q)
);


wire start_q;
wire C_prev;

FDRE #(.INIT(0)) cprev_ff (
    .C(clk), .CE(1'b1), .R(reset_s),
    .D(btnC_s), .Q(C_prev)
);

wire C_edge = btnC_s & ~C_prev;
wire start_d = start_q | C_edge;

FDRE #(.INIT(0)) start_ff (
    .C(clk), .CE(1'b1), .R(reset_s),
    .D(start_d), .Q(start_q)
);

// immortal mode
wire immortal = sw[3];

// lane geometry
wire [9:0] XW = 10'd60;
wire [9:0] X1 = 10'd213;
wire [9:0] X2 = X1 + XW + 10'd10;
wire [9:0] X3 = X2 + XW + 10'd10;

// enable left lane when started
wire left_open = start_q & stab_done;


wire [8:0] right_counter; 
wire [8:0] right_counter_next;
wire right_done = (right_counter == 9'd120);

assign right_counter_next =
    ({9{start_q & ~right_done}} & (right_counter + 9'd1)) |
    ({9{~(start_q & ~right_done)}} & right_counter);

FDRE #(.INIT(0)) r0 (.C(clk), .CE(frame), .R(reset_s), .D(right_counter_next[0]), .Q(right_counter[0]));
FDRE #(.INIT(0)) r1 (.C(clk), .CE(frame), .R(reset_s), .D(right_counter_next[1]), .Q(right_counter[1]));
FDRE #(.INIT(0)) r2 (.C(clk), .CE(frame), .R(reset_s), .D(right_counter_next[2]), .Q(right_counter[2]));
FDRE #(.INIT(0)) r3 (.C(clk), .CE(frame), .R(reset_s), .D(right_counter_next[3]), .Q(right_counter[3]));
FDRE #(.INIT(0)) r4 (.C(clk), .CE(frame), .R(reset_s), .D(right_counter_next[4]), .Q(right_counter[4]));
FDRE #(.INIT(0)) r5 (.C(clk), .CE(frame), .R(reset_s), .D(right_counter_next[5]), .Q(right_counter[5]));
FDRE #(.INIT(0)) r6 (.C(clk), .CE(frame), .R(reset_s), .D(right_counter_next[6]), .Q(right_counter[6]));
FDRE #(.INIT(0)) r7 (.C(clk), .CE(frame), .R(reset_s), .D(right_counter_next[7]), .Q(right_counter[7]));
FDRE #(.INIT(0)) r8 (.C(clk), .CE(frame), .R(reset_s), .D(right_counter_next[8]), .Q(right_counter[8]));

wire right_open = right_done & stab_done;


wire [8:0] mid_counter;
wire [8:0] mid_counter_next;
wire mid_done = (mid_counter == 9'd480);

assign mid_counter_next =
    ({9{start_q & ~mid_done}} & (mid_counter + 9'd1)) |
    ({9{~(start_q & ~mid_done)}} & mid_counter);

FDRE #(.INIT(0)) m0 (.C(clk), .CE(frame), .R(reset_s), .D(mid_counter_next[0]), .Q(mid_counter[0]));
FDRE #(.INIT(0)) m1 (.C(clk), .CE(frame), .R(reset_s), .D(mid_counter_next[1]), .Q(mid_counter[1]));
FDRE #(.INIT(0)) m2 (.C(clk), .CE(frame), .R(reset_s), .D(mid_counter_next[2]), .Q(mid_counter[2]));
FDRE #(.INIT(0)) m3 (.C(clk), .CE(frame), .R(reset_s), .D(mid_counter_next[3]), .Q(mid_counter[3]));
FDRE #(.INIT(0)) m4 (.C(clk), .CE(frame), .R(reset_s), .D(mid_counter_next[4]), .Q(mid_counter[4]));
FDRE #(.INIT(0)) m5 (.C(clk), .CE(frame), .R(reset_s), .D(mid_counter_next[5]), .Q(mid_counter[5]));
FDRE #(.INIT(0)) m6 (.C(clk), .CE(frame), .R(reset_s), .D(mid_counter_next[6]), .Q(mid_counter[6]));
FDRE #(.INIT(0)) m7 (.C(clk), .CE(frame), .R(reset_s), .D(mid_counter_next[7]), .Q(mid_counter[7]));
FDRE #(.INIT(0)) m8 (.C(clk), .CE(frame), .R(reset_s), .D(mid_counter_next[8]), .Q(mid_counter[8]));

wire mid_open = start_q & stab_done;



wire [9:0] slug_x;
wire [9:0] ground_y  = 10'd360;
wire [9:0] hover_min = 10'd300;



wire need_init = ~start_q;

wire [9:0] after_init = slug_x;


//lane center points

wire [9:0] lane_left  = X1 + 10'd30;  
wire [9:0] lane_mid   = X2 + 10'd30;   
wire [9:0] lane_right = X3 + 10'd30;  



wire L_prev;
wire R_prev;

FDRE #(.INIT(0)) lprev (.C(clk), .CE(1'b1), .R(reset_s), .D(btnL_s), .Q(L_prev));
FDRE #(.INIT(0)) rprev (.C(clk), .CE(1'b1), .R(reset_s), .D(btnR_s), .Q(R_prev));

wire L_edge = btnL_s & ~L_prev;
wire R_edge = btnR_s & ~R_prev;

//which track slug is on
wire [9:0] slug_center = slug_x + 10'd8;
wire in_left  = (slug_center >= X1) & (slug_center < X1 + XW);
wire in_middle = (slug_center >= X2) & (slug_center < X2 + XW);
wire in_right = (slug_center >= X3) & (slug_center < X3 + XW);



wire [9:0] stay = slug_x;

wire [9:0] from_left =
      ({10{R_edge}} & lane_mid) |
      ({10{~R_edge}} & stay);

wire [9:0] from_middle =
      ({10{L_edge}} & lane_left)  |
      ({10{R_edge}} & lane_right) |
      ({10{~L_edge & ~R_edge}} & stay);

wire [9:0] from_right =
      ({10{L_edge}} & lane_mid) |
      ({10{~L_edge}} & stay);

wire [9:0] slug_snap_x =
      ({10{in_left}}    & from_left ) |
      ({10{in_middle}}  & from_middle) |
      ({10{in_right}}   & from_right );


wire safe_move = start_q & ~freeze;

wire [9:0] slug_reset_x = lane_mid;

wire [9:0] slug_x_next =
      ({10{reset_s}}   & slug_reset_x) |   
      ({10{need_init}} & slug_reset_x) |  
      ({10{safe_move}} & slug_snap_x)  |   
      ({10{~safe_move}} & slug_x);         


FDRE #(.INIT(1)) slugx0 (.C(clk), .CE(1'b1), .R(reset_s), .D(slug_x_next[0]), .Q(slug_x[0])); // bit 0
FDRE #(.INIT(0)) slugx1 (.C(clk), .CE(1'b1), .R(reset_s), .D(slug_x_next[1]), .Q(slug_x[1])); // bit 1
FDRE #(.INIT(0)) slugx2 (.C(clk), .CE(1'b1), .R(reset_s), .D(slug_x_next[2]), .Q(slug_x[2])); // bit 2
FDRE #(.INIT(1)) slugx3 (.C(clk), .CE(1'b1), .R(reset_s), .D(slug_x_next[3]), .Q(slug_x[3])); // bit 3
FDRE #(.INIT(1)) slugx4 (.C(clk), .CE(1'b1), .R(reset_s), .D(slug_x_next[4]), .Q(slug_x[4])); // bit 4
FDRE #(.INIT(1)) slugx5 (.C(clk), .CE(1'b1), .R(reset_s), .D(slug_x_next[5]), .Q(slug_x[5])); // bit 5
FDRE #(.INIT(0)) slugx6 (.C(clk), .CE(1'b1), .R(reset_s), .D(slug_x_next[6]), .Q(slug_x[6])); // bit 6
FDRE #(.INIT(0)) slugx7 (.C(clk), .CE(1'b1), .R(reset_s), .D(slug_x_next[7]), .Q(slug_x[7])); // bit 7
FDRE #(.INIT(1)) slugx8 (.C(clk), .CE(1'b1), .R(reset_s), .D(slug_x_next[8]), .Q(slug_x[8])); // bit 8
FDRE #(.INIT(0)) slugx9 (.C(clk), .CE(1'b1), .R(reset_s), .D(slug_x_next[9]), .Q(slug_x[9])); // bit 9


wire [9:0] slug_y;
wire safe_y = start_q & stab_done & ~freeze;



wire hover_try = btnU_s & safe_y & in_mid & frame;
wire fall_try  = safe_y & ~hover_try & frame;

wire [9:0] y_up   = slug_y - 10'd2;
wire [9:0] y_down = slug_y + 10'd2;

wire at_top = (slug_y <= hover_min);

wire [9:0] y_after_up =
      ({10{hover_try & ~at_top}} & y_up) |
      ({10{~(hover_try & ~at_top)}} & slug_y);

// clamp down
wire [9:0] y_after_down =
      ({10{fall_try}}   & y_down) |
      ({10{~fall_try}}  & y_after_up);

wire below_min = (y_after_down < hover_min);
wire above_max = (y_after_down > ground_y);

wire [9:0] slug_y_next =({10{freeze}} & slug_y)  |({10{need_init}}& ground_y) |({10{~need_init &  below_min}} & hover_min)  | ({10{~need_init &  above_max}} & ground_y)   | ({10{~need_init & ~below_min & ~above_max}} & y_after_down);

FDRE #(.INIT(0)) slugy0 (.C(clk), .CE(1'b1), .R(reset_s), .D(slug_y_next[0]), .Q(slug_y[0]));
FDRE #(.INIT(0)) slugy1 (.C(clk), .CE(1'b1), .R(reset_s), .D(slug_y_next[1]), .Q(slug_y[1]));
FDRE #(.INIT(0)) slugy2 (.C(clk), .CE(1'b1), .R(reset_s), .D(slug_y_next[2]), .Q(slug_y[2]));
FDRE #(.INIT(1)) slugy3 (.C(clk), .CE(1'b1), .R(reset_s), .D(slug_y_next[3]), .Q(slug_y[3]));
FDRE #(.INIT(0)) slugy4 (.C(clk), .CE(1'b1), .R(reset_s), .D(slug_y_next[4]), .Q(slug_y[4]));
FDRE #(.INIT(1)) slugy5 (.C(clk), .CE(1'b1), .R(reset_s), .D(slug_y_next[5]), .Q(slug_y[5]));
FDRE #(.INIT(0)) slugy6 (.C(clk), .CE(1'b1), .R(reset_s), .D(slug_y_next[6]), .Q(slug_y[6]));
FDRE #(.INIT(1)) slugy7 (.C(clk), .CE(1'b1), .R(reset_s), .D(slug_y_next[7]), .Q(slug_y[7]));
FDRE #(.INIT(0)) slugy8 (.C(clk), .CE(1'b1), .R(reset_s), .D(slug_y_next[8]), .Q(slug_y[8]));
FDRE #(.INIT(0)) slugy9 (.C(clk), .CE(1'b1), .R(reset_s), .D(slug_y_next[9]), .Q(slug_y[9]));


wire [9:0] slug_left  = slug_x;
wire [9:0] slug_right = slug_x + 10'd15;

wire [9:0] mid_left  = X2;
wire [9:0] mid_right = X2 + XW - 10'd1;

wire in_mid = (slug_right >= mid_left) & (slug_left <= mid_right);

wire want_hover = start_q & btnU_s & in_mid;

wire energy_nonzero_or =energy[0] | energy[1] | energy[2] | energy[3] | energy[4] | energy[5] | energy[6] | energy[7];

wire hovering = want_hover & energy_nonzero_or;


wire [7:0] energy;


//use energy
wire use_energy   = want_hover & frame;

wire regen_energy = (~want_hover) & frame;

//check if the energy is 0
wire at_zero = (energy == 8'd0);
//check if energy is full
wire at_full = (energy == 8'd192);


//add or subtract energy
wire [7:0] e_minus = energy - 8'd1;
wire [7:0] e_plus  = energy + 8'd1;



wire [7:0] e_down =({8{use_energy & ~at_zero}} & e_minus) | ({8{~(use_energy & ~at_zero)}} & energy);

wire [7:0] e_up =
      ({8{regen_energy & ~at_full}} & e_plus) |
      ({8{~(regen_energy & ~at_full)}} & e_down);

// freeze
wire [7:0] energy_next =({8{freeze}} & energy) | ({8{~freeze}} & e_up);

FDRE #(.INIT(1)) energy0 (.C(clk), .CE(1'b1), .R(reset_s), .D(energy_next[0]), .Q(energy[0]));
FDRE #(.INIT(1)) energy1 (.C(clk), .CE(1'b1), .R(reset_s), .D(energy_next[1]), .Q(energy[1]));
FDRE #(.INIT(0)) energy2 (.C(clk), .CE(1'b1), .R(reset_s), .D(energy_next[2]), .Q(energy[2]));
FDRE #(.INIT(0)) energy3 (.C(clk), .CE(1'b1), .R(reset_s), .D(energy_next[3]), .Q(energy[3]));
FDRE #(.INIT(0)) energy4 (.C(clk), .CE(1'b1), .R(reset_s), .D(energy_next[4]), .Q(energy[4]));
FDRE #(.INIT(0)) energy5 (.C(clk), .CE(1'b1), .R(reset_s), .D(energy_next[5]), .Q(energy[5]));
FDRE #(.INIT(0)) energy6 (.C(clk), .CE(1'b1), .R(reset_s), .D(energy_next[6]), .Q(energy[6]));
FDRE #(.INIT(0)) energy7 (.C(clk), .CE(1'b1), .R(reset_s), .D(energy_next[7]), .Q(energy[7]));


wire [9:0] L1_y, L1_h, L2_y, L2_h;
wire [9:0] M1_y, M1_h, M2_y, M2_h;
wire [9:0] R1_y, R1_h, R2_y, R2_h;

train_pair_left left_trains(
    .clk(clk),
    .frame(frame),
    .open(left_open),
    .reset(reset_s),
    .freeze(freeze),
    .y_a(L1_y),
    .heighta(L1_h),
    .y_b(L2_y),
    .heightb(L2_h)
);

train_pair_right right_trains(
    .clk(clk),
    .frame(frame),
    .open(right_open),
    .reset(reset_s),
    .freeze(freeze),
    .y_a(R1_y),
    .heighta(R1_h),
    .y_b(R2_y),
    .heightb(R2_h)
);

train_pair_mid middle_trains(
    .clk(clk),
    .frame(frame),
    .open(mid_open),
    .reset(reset_s),
    .freeze(freeze),
    .y_a(M1_y),
    .heighta(M1_h),
    .y_b(M2_y),
    .heightb(M2_h)
);




wire slug_left_track =
    (slug_right >= X1) &
    (slug_left  <  X1 + XW);

wire slug_mid_track =
    (slug_right >= X2) &
    (slug_left  <  X2 + XW);


wire slug_right_track =
    (slug_right >= X3) &
    (slug_left  <  X3 + XW);

wire C_l1_first, C_l2_first;
wire C_m1_first, C_m2_raw;
wire C_r1_raw, C_r2_raw;

// track membership
wire C_L1 = C_l1_first & slug_left_track;
wire C_L2 = C_l2_first & slug_left_track;

wire C_M1 = C_m1_first & slug_mid_track;
wire C_M2 = C_m2_raw   & slug_mid_track;

wire C_R1 = C_r1_raw & slug_right_track;
wire C_R2 = C_r2_raw & slug_right_track;


collision_cell colcel1(
    .slug_horizontal(slug_x),
    .slug_vertical  (slug_y),
    .train_x        (X1),
    .train_y        (L1_y),
    .train_h        (L1_h),
    .hover_ok       (hovering),
    .crash          (C_l1_first)
);

collision_cell colcel2(
    .slug_horizontal(slug_x),
    .slug_vertical  (slug_y),
    .train_x        (X1),
    .train_y        (L2_y),
    .train_h        (L2_h),
    .hover_ok       (hovering),
    .crash          (C_l2_first)
);

collision_cell colmid1(
    .slug_horizontal(slug_x),
    .slug_vertical  (slug_y),
    .train_x        (X2),
    .train_y        (M1_y),
    .train_h        (M1_h),
    .hover_ok       (hovering),
    .crash          (C_m1_first)
);

collision_cell colmid2(
    .slug_horizontal(slug_x),
    .slug_vertical  (slug_y),
    .train_x        (X2),
    .train_y        (M2_y),
    .train_h        (M2_h),
    .hover_ok       (hovering),
    .crash          (C_m2_raw)
);

collision_cell colright1(
    .slug_horizontal(slug_x),
    .slug_vertical  (slug_y),
    .train_x        (X3),
    .train_y        (R1_y),
    .train_h        (R1_h),
    .hover_ok       (hovering),
    .crash          (C_r1_raw)
);

collision_cell colright2(
    .slug_horizontal(slug_x),
    .slug_vertical  (slug_y),
    .train_x        (X3),
    .train_y        (R2_y),
    .train_h        (R2_h),
    .hover_ok       (hovering),
    .crash          (C_r2_raw)
);


wire crash_left =
    (C_l1_first | C_l2_first) &   
    slug_left_track &             
    left_open &                   
    start_q &                     
    stab_done &                   
    ~reset_s &                    
    ~immortal;                    

wire crash_mid =
    (C_m1_first | C_m2_raw) &     
    slug_mid_track &              
    mid_open &                   
    start_q &
    stab_done &
    ~reset_s &
    ~immortal;

wire crash_right =
    (C_r1_raw | C_r2_raw) &      
    slug_right_track &
    right_open &
    start_q &
    stab_done &
    ~reset_s &
    ~immortal;

//detect crash if it occurs in any of the three tracks
wire crash_detect =( crash_left | crash_mid | crash_right);



//lose energy
wire energy_zero_or =energy[0] | energy[1] | energy[2] | energy[3] | energy[4] | energy[5] | energy[6] | energy[7];

wire energy_zero = ~energy_zero_or;

wire hover_raw = btnU_s & start_q & in_mid & frame;

wire energy_kill =energy_zero &hover_raw &start_q &stab_done &~immortal;


wire crash_suppressed       = crash_detect & start_q & stab_done & ~reset_s;
wire energy_kill_suppressed = energy_kill   & ~reset_s;

// next state
wire game_over_d =
      game_over_q |
      (crash_suppressed       & ~game_over_q) |
      (energy_kill_suppressed & ~game_over_q);

// game-over register
FDRE #(.INIT(0)) go_ff(
    .C(clk),
    .CE(1'b1),
    .R(reset_s),
    .D(game_over_d),
    .Q(game_over_q)
);

//freeze if game over

wire freeze = game_over_q;


wire flash_q;
wire flash_d = ~flash_q;

FDRE #(.INIT(0)) flashff (
    .C(clk),
    .CE(frame),
    .R(reset_s),
    .D(flash_d),
    .Q(flash_q)
);

//enable flash only while hovering or when game ends

wire flash_enable = hovering | game_over_q;
wire flash_kill   = flash_enable & flash_q;

wire slug_visible = ~flash_kill;


//draw the slug

wire slug_on =(hcount >= slug_x) &(hcount <  slug_x + 10'd16) &(vcount >= slug_y) &(vcount <  slug_y + 10'd16);

wire slug_pix = slug_on & slug_visible;


wire [9:0] slug_bottom = slug_y + 10'd16;







//detect scoring


wire [9:0] L1_bottom = L1_y + L1_h;
wire [9:0] L2_bottom = L2_y + L2_h;

wire [9:0] M1_bottom = M1_y + M1_h;
wire [9:0] M2_bottom = M2_y + M2_h;

wire [9:0] R1_bottom = R1_y + R1_h;
wire [9:0] R2_bottom = R2_y + R2_h;





wire [9:0] L1_bot = L1_y + L1_h;
wire [9:0] L2_bot = L2_y + L2_h;

wire [9:0] M1_bot = M1_y + M1_h;
wire [9:0] M2_bot = M2_y + M2_h;

wire [9:0] R1_bot = R1_y + R1_h;
wire [9:0] R2_bot = R2_y + R2_h;


//detect score in each of the three tracks

wire score_L1_on =(slug_bottom >= L1_y) &(slug_bottom <= L1_bot) &slug_left_track;

wire score_L2_on =(slug_bottom >= L2_y) &(slug_bottom <= L2_bot) &slug_left_track;

wire score_M1_on =(slug_bottom >= M1_y) & (slug_bottom <= M1_bot) & slug_mid_track;

wire score_M2_on =(slug_bottom >= M2_y) &(slug_bottom <= M2_bot) &slug_mid_track;

wire score_R1_on =(slug_bottom >= R1_y) &(slug_bottom <= R1_bot) &slug_right_track;

wire score_R2_on =(slug_bottom >= R2_y) &(slug_bottom <= R2_bot) & slug_right_track;




// slug is below the train
wire below_L1, below_L2, below_M1, below_M2, below_R1, below_R2;

FDRE #(.INIT(1)) bel1 (.C(clk), .CE(1'b1), .R(reset_s),.D(slug_bottom < L1_y), .Q(below_L1));
FDRE #(.INIT(1)) bel2 (.C(clk), .CE(1'b1), .R(reset_s),.D(slug_bottom < L2_y), .Q(below_L2));

FDRE #(.INIT(1)) bem1 (.C(clk), .CE(1'b1), .R(reset_s),.D(slug_bottom < M1_y), .Q(below_M1));
FDRE #(.INIT(1)) bem2 (.C(clk), .CE(1'b1), .R(reset_s),.D(slug_bottom < M2_y), .Q(below_M2));

FDRE #(.INIT(1)) ber1 (.C(clk), .CE(1'b1), .R(reset_s),.D(slug_bottom < R1_y), .Q(below_R1));
FDRE #(.INIT(1)) bre2 (.C(clk), .CE(1'b1), .R(reset_s),.D(slug_bottom < R2_y), .Q(below_R2));


//detect train borders
wire score_L1_pass = below_L1 & (slug_bottom >= L1_y) & slug_left_track;
wire score_L2_pass = below_L2 & (slug_bottom >= L2_y) & slug_left_track;

wire score_M1_pass = below_M1 & (slug_bottom >= M1_y) & slug_mid_track;
wire score_M2_pass = below_M2 & (slug_bottom >= M2_y) & slug_mid_track;

wire score_R1_pass = below_R1 & (slug_bottom >= R1_y) & slug_right_track;
wire score_R2_pass = below_R2 & (slug_bottom >= R2_y) & slug_right_track;



wire score_raw =score_L1_on | score_L2_on |score_M1_on | score_M2_on | score_R1_on | score_R2_on | score_L1_pass | score_L2_pass | score_M1_pass | score_M2_pass |score_R1_pass | score_R2_pass;



wire score_q;
FDRE #(.INIT(0)) score1 (
    .C(clk), .CE(1'b1), .R(reset_s),
    .D(score_raw), .Q(score_q)
);

wire score_prev;
FDRE #(.INIT(0)) score2 (
    .C(clk), .CE(1'b1), .R(reset_s),
    .D(score_q), .Q(score_prev)
);

wire score_event =
      score_q & ~score_prev &
      start_q & stab_done & ~freeze & ~game_over_q;


wire [7:0] score;

countU10 scored(
    .clk(clk),
    .up_i(score_event),
    .load_i(reset_s),
    .D(8'd0),
    .Q(score)
);









wire digsel_fixed_q;
wire digsel_fixed_d = ~digsel_fixed_q;

FDRE #(.INIT(0)) digsel_fix_ff(
    .C(clk),
    .CE(1'b1),
    .R(reset_s),
    .D(digsel_fixed_d),
    .Q(digsel_fixed_q)
);

wire digsel_use = digsel_fixed_q;


//seven segment display from lab 2
wire [3:0] low  = score[3:0];
wire [3:0] high = score[7:4];

wire [6:0] seg_low;
wire [6:0] seg_high;

hex7seg H0 (.hex(low),  .seg(seg_low));
hex7seg H1 (.hex(high), .seg(seg_high));



assign seg[0] = ((~digsel) & seg_low[0]) | (digsel & seg_high[0]);
assign seg[1] = ((~digsel) & seg_low[1]) | (digsel & seg_high[1]);
assign seg[2] = ((~digsel) & seg_low[2]) | (digsel & seg_high[2]);
assign seg[3] = ((~digsel) & seg_low[3]) | (digsel & seg_high[3]);
assign seg[4] = ((~digsel) & seg_low[4]) | (digsel & seg_high[4]);
assign seg[5] = ((~digsel) & seg_low[5]) | (digsel & seg_high[5]);
assign seg[6] = ((~digsel) & seg_low[6]) | (digsel & seg_high[6]);

assign an[0] =  digsel;  
assign an[1] = ~digsel; 
assign an[2] = 1'b1;
assign an[3] = 1'b1;



wire [2:0] flash_div_q;
wire [2:0] flash_div_next = flash_div_q + 3'd1;


//slow down flash
wire flash2_tick = (flash_div_q == 3'd7);

// prescaler FDREs
FDRE #(.INIT(0)) fdiv0 (.C(clk), .CE(frame), .R(reset_s), .D(flash_div_next[0]), .Q(flash_div_q[0]));
FDRE #(.INIT(0)) fdiv1 (.C(clk), .CE(frame), .R(reset_s), .D(flash_div_next[1]), .Q(flash_div_q[1]));
FDRE #(.INIT(0)) fdiv2 (.C(clk), .CE(frame), .R(reset_s), .D(flash_div_next[2]), .Q(flash_div_q[2]));

//flash different colors
wire [1:0] flash2_q;
wire [1:0] flash2_next = flash2_q + 2'b01;

wire flash2_ce = flash2_tick & frame;

// flash2 FDREs
FDRE #(.INIT(0)) f20 (.C(clk), .CE(flash2_ce), .R(reset_s),
                      .D(flash2_next[0]), .Q(flash2_q[0]));

FDRE #(.INIT(0)) f21 (.C(clk), .CE(flash2_ce), .R(reset_s),
                      .D(flash2_next[1]), .Q(flash2_q[1]));

wire [1:0] flash2 = flash2_q;

wire [3:0] y_red   = ({4{slug_pix}} & 4'b1111);
wire [3:0] y_green = ({4{slug_pix}} & 4'b1111);
wire [3:0] y_blue  = ({4{slug_pix}} & 4'b0000);

wire [3:0] f0_red   = y_red;

wire [3:0] f0_green = y_green;
wire [3:0] f0_blue  = y_blue;

wire [3:0] f1_red   = ({4{slug_pix}} & 4'b1111);
wire [3:0] f1_green = ({4{slug_pix}} & 4'b0000);
wire [3:0] f1_blue  = ({4{slug_pix}} & 4'b1111);

wire [3:0] f2_red   = 4'b0000;
wire [3:0] f2_green = 4'b0000;
wire [3:0] f2_blue  = ({4{slug_pix}} & 4'b1111);

wire [3:0] f3_red   = 4'b0000;
wire [3:0] f3_green = ({4{slug_pix}} & 4'b1111);
wire [3:0] f3_blue  = 4'b0000;

wire usef0 = (flash2 == 2'b00);
wire usef1 = (flash2 == 2'b01);
wire usef2 = (flash2 == 2'b10);
wire usef3 = (flash2 == 2'b11);


//alternate different flash colors
wire [3:0] hf_red =
      ({4{usef0}} & f0_red) |
      ({4{usef1}} & f1_red) |
      ({4{usef2}} & f2_red) |
      ({4{usef3}} & f3_red);

wire [3:0] hf_green =
      ({4{usef0}} & f0_green) |
      ({4{usef1}} & f1_green) |
      ({4{usef2}} & f2_green) |
      ({4{usef3}} & f3_green);

wire [3:0] hf_blue =
      ({4{usef0}} & f0_blue) |
      ({4{usef1}} & f1_blue) |
      ({4{usef2}} & f2_blue) |
      ({4{usef3}} & f3_blue);



//slug color
wire [3:0] sl_red   = ({4{hovering}} & hf_red)   | ({4{~hovering}} & y_red);
wire [3:0] sl_green = ({4{hovering}} & hf_green) | ({4{~hovering}} & y_green);
wire [3:0] sl_blue  = ({4{hovering}} & hf_blue)  | ({4{~hovering}} & y_blue);


//draw tracks

wire [3:0] gray_red   = 4'b0101;
wire [3:0] gray_green = 4'b0101;
wire [3:0] gray_blue  = 4'b0101;

wire track_left_cont =active &(hcount >= X1) & (hcount < X1 + XW);

wire track_mid_cont =active &(hcount >= X2) & (hcount < X2 + XW);

wire track_right_cont =active & (hcount >= X3) & (hcount < X3 + XW);

wire tracks_on = track_left_cont | track_mid_cont | track_right_cont;

// track color output
wire [3:0] train_red   = ({4{tracks_on}} & gray_red);
wire [3:0] train_green = ({4{tracks_on}} & gray_green);
wire [3:0] train_blue  = ({4{tracks_on}} & gray_blue);

//draw train 
wire train_left_on =active &(hcount >= X1) & (hcount < X1 + XW) &(vcount >= L1_y) & (vcount < L1_y + L1_h);

wire train_left2_on =
    active &
    (hcount >= X1) & (hcount < X1 + XW) &
    (vcount >= L2_y) & (vcount < L2_y + L2_h);

wire train_mid_on =
    active &
    (hcount >= X2) & (hcount < X2 + XW) &
    (vcount >= M1_y) & (vcount < M1_y + M1_h);

wire train_mid2_on =
    active &
    (hcount >= X2) & (hcount < X2 + XW) &
    (vcount >= M2_y) & (vcount < M2_y + M2_h);

wire train_right_on =
    active &
    (hcount >= X3) & (hcount < X3 + XW) &
    (vcount >= R1_y) & (vcount < R1_y + R1_h);

wire train_right2_on =
    active &
    (hcount >= X3) & (hcount < X3 + XW) &
    (vcount >= R2_y) & (vcount < R2_y + R2_h);

wire anytrain =
      train_left_on  | train_left2_on |
      train_mid_on   | train_mid2_on  |
      train_right_on | train_right2_on;

wire [3:0] trn_red   = ({4{anytrain}} & 4'b0000);
wire [3:0] trn_green = ({4{anytrain}} & 4'b0000);
wire [3:0] trn_blue  = ({4{anytrain}} & 4'b1111);


wire border =
    (vcount < 10'd8)      |
    (vcount >= 10'd472)   |
    (hcount < 10'd8)      |
    (hcount >= 10'd632);

wire [3:0] white = 4'b1111;

wire [3:0] br_red   = ({4{border}} & white);
wire [3:0] br_green = ({4{border}} & white);
wire [3:0] br_blue  = ({4{border}} & white);


//draw energy bar

wire [9:0] bar_top    = 10'd8;
wire [9:0] bar_bottom = 10'd28;

// energy (0–192) extends bar downward from bar_top
wire [9:0] extend_down = bar_top + {2'b00, energy};

wire energy_on =
    (hcount >= 10'd8)  &
    (hcount <  10'd28) &
    (vcount >= bar_top) &
    (vcount <  extend_down);

wire [3:0] en_green = ({4{energy_on}} & 4'b1111);



//decide what's R, G, or B

wire [3:0] R = sl_red   | train_red   | trn_red   | br_red;
wire [3:0] G = sl_green | train_green | trn_green | br_green | en_green;
wire [3:0] B = sl_blue  | train_blue  | trn_blue  | br_blue;


//set the colors 
assign vgaRed   = ({4{active}} & R);
assign vgaGreen = ({4{active}} & G);
assign vgaBlue  = ({4{active}} & B);


endmodule



