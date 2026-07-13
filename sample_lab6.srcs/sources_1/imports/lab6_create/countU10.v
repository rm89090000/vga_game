module countU10(
    input        clk,
    input        up_i,
    input        load_i,
    input  [7:0] D,
    output [7:0] Q
);

    wire [7:0] increment;

    assign increment[0] = ~Q[0];
    assign increment[1] = Q[1] ^ Q[0];
    assign increment[2] = Q[2] ^ (Q[1] & Q[0]);
    assign increment[3] = Q[3] ^ (Q[2] & Q[1] & Q[0]);
    assign increment[4] = Q[4] ^ (Q[3] & Q[2] & Q[1] & Q[0]);
    assign increment[5] = Q[5] ^ (Q[4] & Q[3] & Q[2] & Q[1] & Q[0]);
    assign increment[6] = Q[6] ^ (Q[5] & Q[4] & Q[3] & Q[2] & Q[1] & Q[0]);
    assign increment[7] = Q[7] ^ (Q[6] & Q[5] & Q[4] & Q[3] & Q[2] & Q[1] & Q[0]);

    wire [7:0] next_state;

    assign next_state[0] = (load_i & D[0]) | (~load_i & ((up_i & increment[0]) | (~up_i & Q[0])));
    assign next_state[1] = (load_i & D[1]) | (~load_i & ((up_i & increment[1]) | (~up_i & Q[1])));
    assign next_state[2] = (load_i & D[2]) | (~load_i & ((up_i & increment[2]) | (~up_i & Q[2])));
    assign next_state[3] = (load_i & D[3]) | (~load_i & ((up_i & increment[3]) | (~up_i & Q[3])));
    assign next_state[4] = (load_i & D[4]) | (~load_i & ((up_i & increment[4]) | (~up_i & Q[4])));
    assign next_state[5] = (load_i & D[5]) | (~load_i & ((up_i & increment[5]) | (~up_i & Q[5])));
    assign next_state[6] = (load_i & D[6]) | (~load_i & ((up_i & increment[6]) | (~up_i & Q[6])));
    assign next_state[7] = (load_i & D[7]) | (~load_i & ((up_i & increment[7]) | (~up_i & Q[7])));

    FDRE #(.INIT(1'b0)) flip_flop_0 (.C(clk), .CE(1'b1), .R(1'b0), .D(next_state[0]), .Q(Q[0]));
    FDRE #(.INIT(1'b0)) flip_flop_1 (.C(clk), .CE(1'b1), .R(1'b0), .D(next_state[1]), .Q(Q[1]));
    FDRE #(.INIT(1'b0)) flip_flop_2 (.C(clk), .CE(1'b1), .R(1'b0), .D(next_state[2]), .Q(Q[2]));
    FDRE #(.INIT(1'b0)) flip_flop_3 (.C(clk), .CE(1'b1), .R(1'b0), .D(next_state[3]), .Q(Q[3]));
    FDRE #(.INIT(1'b0)) flip_flop_4 (.C(clk), .CE(1'b1), .R(1'b0), .D(next_state[4]), .Q(Q[4]));
    FDRE #(.INIT(1'b0)) flip_flop_5 (.C(clk), .CE(1'b1), .R(1'b0), .D(next_state[5]), .Q(Q[5]));
    FDRE #(.INIT(1'b0)) flip_flop_6 (.C(clk), .CE(1'b1), .R(1'b0), .D(next_state[6]), .Q(Q[6]));
    FDRE #(.INIT(1'b0)) flip_flop_7 (.C(clk), .CE(1'b1), .R(1'b0), .D(next_state[7]), .Q(Q[7]));

endmodule
