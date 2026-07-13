module train_pair_right(
    input  clk,
    input  frame,
    input  open,
    input  reset,
    input  freeze,
    output [9:0] y_a,
    output [9:0] heighta,
    output [9:0] y_b,
    output [9:0] heightb
);

wire opened_q;
wire opened_d = opened_q | open;

FDRE #(.INIT(0)) ff_open(
    .C(clk), .CE(1'b1), .R(reset),
    .D(opened_d), .Q(opened_q)
);

wire go = opened_q & ~freeze;

wire [5:0] rA_q, randA_next;
wire rA_fb = rA_q[5] ^ rA_q[4] ^ rA_q[2] ^ rA_q[0];

assign randA_next = {rA_q[4:0], rA_fb};

FDRE #(.INIT(1)) flips0 (.C(clk), .CE(frame), .R(reset), .D(randA_next[0]), .Q(rA_q[0]));
FDRE #(.INIT(0)) flips1 (.C(clk), .CE(frame), .R(reset), .D(randA_next[1]), .Q(rA_q[1]));
FDRE #(.INIT(0)) flips2 (.C(clk), .CE(frame), .R(reset), .D(randA_next[2]), .Q(rA_q[2]));
FDRE #(.INIT(0)) flips3 (.C(clk), .CE(frame), .R(reset), .D(randA_next[3]), .Q(rA_q[3]));
FDRE #(.INIT(0)) a4     (.C(clk), .CE(frame), .R(reset), .D(randA_next[4]), .Q(rA_q[4]));
FDRE #(.INIT(0)) a5     (.C(clk), .CE(frame), .R(reset), .D(randA_next[5]), .Q(rA_q[5]));

wire rA_zero =~(rA_q[0] | rA_q[1] | rA_q[2] | rA_q[3] | rA_q[4] | rA_q[5]);

wire [5:0] rA_safe =
      ({6{ rA_zero}} & 6'd1) |
      ({6{~rA_zero}} & rA_q);

wire [9:0] heightA_new = 10'd60 + rA_safe;

wire [6:0] wA_q, wA_next;
wire wA_fb = wA_q[6] ^ wA_q[5] ^ wA_q[4] ^ wA_q[0];

assign wA_next = {wA_q[5:0], wA_fb};

FDRE #(.INIT(1)) wa0 (.C(clk), .CE(frame), .R(reset), .D(wA_next[0]), .Q(wA_q[0]));
FDRE #(.INIT(0)) wa1 (.C(clk), .CE(frame), .R(reset), .D(wA_next[1]), .Q(wA_q[1]));
FDRE #(.INIT(0)) wa2 (.C(clk), .CE(frame), .R(reset), .D(wA_next[2]), .Q(wA_q[2]));
FDRE #(.INIT(0)) wa3 (.C(clk), .CE(frame), .R(reset), .D(wA_next[3]), .Q(wA_q[3]));
FDRE #(.INIT(0)) wa4 (.C(clk), .CE(frame), .R(reset), .D(wA_next[4]), .Q(wA_q[4]));
FDRE #(.INIT(0)) wa5 (.C(clk), .CE(frame), .R(reset), .D(wA_next[5]), .Q(wA_q[5]));
FDRE #(.INIT(0)) wa6 (.C(clk), .CE(frame), .R(reset), .D(wA_next[6]), .Q(wA_q[6]));

wire [6:0] waitA_new = wA_q;

wire [6:0] waitA_q;
wire doneA = (waitA_q == waitA_new);
wire [6:0] waitA_inc = waitA_q + 7'd1;

wire sel_resetA   = reset;
wire sel_freezeA  = freeze;
wire sel_incA     = go & ~doneA;
wire sel_doneA    = go & doneA;
wire sel_holdA    = ~(sel_resetA | sel_freezeA | sel_incA | sel_doneA);

wire [6:0] waitA_next =
      ({7{sel_resetA}}  & 7'd0)      |
      ({7{sel_freezeA}} & waitA_q)   |
      ({7{sel_incA}}    & waitA_inc) |
      ({7{sel_doneA}}   & 7'd0)      |
      ({7{sel_holdA}}   & waitA_q);

FDRE #(.INIT(0)) wcA0 (.C(clk), .CE(frame), .R(reset), .D(waitA_next[0]), .Q(waitA_q[0]));
FDRE #(.INIT(0)) wcA1 (.C(clk), .CE(frame), .R(reset), .D(waitA_next[1]), .Q(waitA_q[1]));
FDRE #(.INIT(0)) wcA2 (.C(clk), .CE(frame), .R(reset), .D(waitA_next[2]), .Q(waitA_q[2]));
FDRE #(.INIT(0)) wcA3 (.C(clk), .CE(frame), .R(reset), .D(waitA_next[3]), .Q(waitA_q[3]));
FDRE #(.INIT(0)) wcA4 (.C(clk), .CE(frame), .R(reset), .D(waitA_next[4]), .Q(waitA_q[4]));
FDRE #(.INIT(0)) wcA5 (.C(clk), .CE(frame), .R(reset), .D(waitA_next[5]), .Q(waitA_q[5]));
FDRE #(.INIT(0)) wcA6 (.C(clk), .CE(frame), .R(reset), .D(waitA_next[6]), .Q(waitA_q[6]));

wire allowA = doneA;

wire wrapA = (y_q_height == 10'd478);
wire captureA = allowA & wrapA;

wire sel_h_resetA  = reset;
wire sel_h_freezeA = freeze;
wire sel_h_capA    = captureA;
wire sel_h_holdA   = ~(sel_h_resetA | sel_h_freezeA | sel_h_capA);

wire [9:0] org_height_1;

wire heightA_zero = (org_height_1 == 10'd0);

wire [9:0] org_height_1_safe =
      ({10{heightA_zero}} & (10'd60 + 10'd1)) |
      ({10{~heightA_zero}} & org_height_1);

wire [9:0] org_height_1_next =
      ({10{sel_h_resetA}}  & (10'd60 + 10'd1)) |
      ({10{sel_h_freezeA}} & org_height_1_safe) |
      ({10{sel_h_capA}}    & heightA_new) |
      ({10{sel_h_holdA}}   & org_height_1_safe);

FDRE #(.INIT(0)) hA0 (.C(clk), .CE(frame), .R(reset), .D(org_height_1_next[0]), .Q(org_height_1[0]));
FDRE #(.INIT(0)) hA1 (.C(clk), .CE(frame), .R(reset), .D(org_height_1_next[1]), .Q(org_height_1[1]));
FDRE #(.INIT(0)) hA2 (.C(clk), .CE(frame), .R(reset), .D(org_height_1_next[2]), .Q(org_height_1[2]));
FDRE #(.INIT(0)) hA3 (.C(clk), .CE(frame), .R(reset), .D(org_height_1_next[3]), .Q(org_height_1[3]));
FDRE #(.INIT(0)) hA4 (.C(clk), .CE(frame), .R(reset), .D(org_height_1_next[4]), .Q(org_height_1[4]));
FDRE #(.INIT(0)) hA5 (.C(clk), .CE(frame), .R(reset), .D(org_height_1_next[5]), .Q(org_height_1[5]));
FDRE #(.INIT(0)) hA6 (.C(clk), .CE(frame), .R(reset), .D(org_height_1_next[6]), .Q(org_height_1[6]));
FDRE #(.INIT(0)) hA7 (.C(clk), .CE(frame), .R(reset), .D(org_height_1_next[7]), .Q(org_height_1[7]));
FDRE #(.INIT(0)) hA8 (.C(clk), .CE(frame), .R(reset), .D(org_height_1_next[8]), .Q(org_height_1[8]));
FDRE #(.INIT(0)) hA9 (.C(clk), .CE(frame), .R(reset), .D(org_height_1_next[9]), .Q(org_height_1[9]));

assign heighta = org_height_1;

wire [9:0] y_q_height;
wire [9:0] y_plus = y_q_height + 10'd1;

wire sel_y_resetA = reset;
wire sel_y_freezeA = freeze;
wire sel_y_wrapA   = go &  allowA & wrapA;
wire sel_y_incA    = go & allowA & ~wrapA;
wire sel_y_holdA   = ~(sel_y_resetA | sel_y_freezeA | sel_y_wrapA | sel_y_incA);

wire [9:0] y_next =
      ({10{sel_y_resetA}} & 10'd480) |
      ({10{sel_y_freezeA}} & y_q_height) |
      ({10{sel_y_wrapA}}   & 10'd0) |
      ({10{sel_y_incA}}    & y_plus) |
      ({10{sel_y_holdA}}   & y_q_height);

FDRE #(.INIT(0)) yH0 (.C(clk), .CE(frame), .R(reset), .D(y_next[0]), .Q(y_q_height[0]));
FDRE #(.INIT(0)) yH1 (.C(clk), .CE(frame), .R(reset), .D(y_next[1]), .Q(y_q_height[1]));
FDRE #(.INIT(0)) yH2 (.C(clk), .CE(frame), .R(reset), .D(y_next[2]), .Q(y_q_height[2]));
FDRE #(.INIT(0)) yH3 (.C(clk), .CE(frame), .R(reset), .D(y_next[3]), .Q(y_q_height[3]));
FDRE #(.INIT(0)) yH4 (.C(clk), .CE(frame), .R(reset), .D(y_next[4]), .Q(y_q_height[4]));
FDRE #(.INIT(0)) yH5 (.C(clk), .CE(frame), .R(reset), .D(y_next[5]), .Q(y_q_height[5]));
FDRE #(.INIT(0)) yH6 (.C(clk), .CE(frame), .R(reset), .D(y_next[6]), .Q(y_q_height[6]));
FDRE #(.INIT(0)) yH7 (.C(clk), .CE(frame), .R(reset), .D(y_next[7]), .Q(y_q_height[7]));
FDRE #(.INIT(0)) yH8 (.C(clk), .CE(frame), .R(reset), .D(y_next[8]), .Q(y_q_height[8]));
FDRE #(.INIT(0)) yH9 (.C(clk), .CE(frame), .R(reset), .D(y_next[9]), .Q(y_q_height[9]));

assign y_a = y_q_height;

assign heightb = 10'd80;

wire [9:0] y_height_b;
wire [9:0] yB_plus = y_height_b + 10'd1;

wire wrapB = (y_height_b >= 10'd479);

wire sel_yB_reset = reset;
wire sel_yB_freeze = freeze;
wire sel_yB_wrap = go & wrapB;
wire sel_yB_inc  = go & ~wrapB;
wire sel_yB_hold = ~(sel_yB_reset | sel_yB_freeze | sel_yB_wrap | sel_yB_inc);

wire [9:0] yB_next =
      ({10{sel_yB_reset}} & 10'd480) |
      ({10{sel_yB_freeze}} & y_height_b) |
      ({10{sel_yB_wrap}}   & 10'd0) |
      ({10{sel_yB_inc}}    & yB_plus) |
      ({10{sel_yB_hold}}   & y_height_b);

FDRE #(.INIT(0)) yB0 (.C(clk), .CE(frame), .R(reset), .D(yB_next[0]), .Q(y_height_b[0]));
FDRE #(.INIT(0)) yB1 (.C(clk), .CE(frame), .R(reset), .D(yB_next[1]), .Q(y_height_b[1]));
FDRE #(.INIT(0)) yB2 (.C(clk), .CE(frame), .R(reset), .D(yB_next[2]), .Q(y_height_b[2]));
FDRE #(.INIT(0)) yB3 (.C(clk), .CE(frame), .R(reset), .D(yB_next[3]), .Q(y_height_b[3]));
FDRE #(.INIT(0)) yB4 (.C(clk), .CE(frame), .R(reset), .D(yB_next[4]), .Q(y_height_b[4]));
FDRE #(.INIT(0)) yB5 (.C(clk), .CE(frame), .R(reset), .D(yB_next[5]), .Q(y_height_b[5]));
FDRE #(.INIT(0)) yB6 (.C(clk), .CE(frame), .R(reset), .D(yB_next[6]), .Q(y_height_b[6]));
FDRE #(.INIT(0)) yB7 (.C(clk), .CE(frame), .R(reset), .D(yB_next[7]), .Q(y_height_b[7]));
FDRE #(.INIT(0)) yB8 (.C(clk), .CE(frame), .R(reset), .D(yB_next[8]), .Q(y_height_b[8]));
FDRE #(.INIT(0)) yB9 (.C(clk), .CE(frame), .R(reset), .D(yB_next[9]), .Q(y_height_b[9]));

assign y_b = y_height_b;

endmodule
