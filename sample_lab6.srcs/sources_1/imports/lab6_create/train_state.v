

module train_state(
    input  clk,
    input  frame,
    input  reset,
    input  freeze,         
    input  activate,       
    output [9:0] y,
    output [9:0] h
);


wire [5:0] rnd, rnd_next;

wire fb = rnd[5] ^ rnd[4] ^ rnd[2] ^ rnd[0];

assign rnd_next[0] = rnd[1];
assign rnd_next[1] = rnd[2];
assign rnd_next[2] = rnd[3];
assign rnd_next[3] = rnd[4];
assign rnd_next[4] = rnd[5];
assign rnd_next[5] = fb;

//store lfsr values
FDRE #(.INIT(1)) rands0 (.C(clk), .CE(frame & ~freeze), .R(reset), .D(rnd_next[0]), .Q(rnd[0]));
FDRE #(.INIT(0)) randsr1 (.C(clk), .CE(frame & ~freeze), .R(reset), .D(rnd_next[1]), .Q(rnd[1]));
FDRE #(.INIT(0)) randsr2 (.C(clk), .CE(frame & ~freeze), .R(reset), .D(rnd_next[2]), .Q(rnd[2]));
FDRE #(.INIT(0)) randsr3 (.C(clk), .CE(frame & ~freeze), .R(reset), .D(rnd_next[3]), .Q(rnd[3]));
FDRE #(.INIT(0)) randsr4 (.C(clk), .CE(frame & ~freeze), .R(reset), .D(rnd_next[4]), .Q(rnd[4]));
FDRE #(.INIT(0)) randsr5 (.C(clk), .CE(frame & ~freeze), .R(reset), .D(rnd_next[5]), .Q(rnd[5]));


wire [9:0] new_height;
assign new_height = 10'd60 + {4'b0000, rnd};

wire [9:0] h_q, h_next;

assign h_next = ({10{freeze}} & h_q) | ({10{(~freeze) & activate}} & new_height) | ({10{(~freeze) & (~activate)}} & h_q);         

FDRE #(.INIT(0)) h0 (.C(clk), .CE(frame), .R(reset), .D(h_next[0]), .Q(h_q[0]));
FDRE #(.INIT(0)) h1 (.C(clk), .CE(frame), .R(reset), .D(h_next[1]), .Q(h_q[1]));
FDRE #(.INIT(0)) h2 (.C(clk), .CE(frame), .R(reset), .D(h_next[2]), .Q(h_q[2]));
FDRE #(.INIT(0)) h3 (.C(clk), .CE(frame), .R(reset), .D(h_next[3]), .Q(h_q[3]));
FDRE #(.INIT(0)) h4 (.C(clk), .CE(frame), .R(reset), .D(h_next[4]), .Q(h_q[4]));
FDRE #(.INIT(0)) h5 (.C(clk), .CE(frame), .R(reset), .D(h_next[5]), .Q(h_q[5]));
FDRE #(.INIT(0)) h6 (.C(clk), .CE(frame), .R(reset), .D(h_next[6]), .Q(h_q[6]));
FDRE #(.INIT(0)) h7 (.C(clk), .CE(frame), .R(reset), .D(h_next[7]), .Q(h_q[7]));
FDRE #(.INIT(0)) h8 (.C(clk), .CE(frame), .R(reset), .D(h_next[8]), .Q(h_q[8]));
FDRE #(.INIT(0)) h9 (.C(clk), .CE(frame), .R(reset), .D(h_next[9]), .Q(h_q[9]));

assign h = h_q;


wire [9:0] y_plus = y_q + 10'd1;

wire wrap = (y_plus >= 10'd480);

wire [9:0] y_next =({10{freeze}} & y_q) | ({10{(~freeze)&wrap}}   & 10'd0) | ({10{(~freeze)&~wrap}}  & y_plus); // normal falling motion

//store y values 
FDRE #(.INIT(0)) y0 (.C(clk), .CE(frame), .R(reset), .D(y_next[0]), .Q(y_q[0]));
FDRE #(.INIT(0)) y1 (.C(clk), .CE(frame), .R(reset), .D(y_next[1]), .Q(y_q[1]));
FDRE #(.INIT(0)) y2 (.C(clk), .CE(frame), .R(reset), .D(y_next[2]), .Q(y_q[2]));
FDRE #(.INIT(0)) y3 (.C(clk), .CE(frame), .R(reset), .D(y_next[3]), .Q(y_q[3]));
FDRE #(.INIT(0)) y4 (.C(clk), .CE(frame), .R(reset), .D(y_next[4]), .Q(y_q[4]));
FDRE #(.INIT(0)) y5 (.C(clk), .CE(frame), .R(reset), .D(y_next[5]), .Q(y_q[5]));
FDRE #(.INIT(0)) y6 (.C(clk), .CE(frame), .R(reset), .D(y_next[6]), .Q(y_q[6]));
FDRE #(.INIT(0)) y7 (.C(clk), .CE(frame), .R(reset), .D(y_next[7]), .Q(y_q[7]));
FDRE #(.INIT(0)) y8 (.C(clk), .CE(frame), .R(reset), .D(y_next[8]), .Q(y_q[8]));
FDRE #(.INIT(0)) y9 (.C(clk), .CE(frame), .R(reset), .D(y_next[9]), .Q(y_q[9]));

assign y = y_q;

endmodule
