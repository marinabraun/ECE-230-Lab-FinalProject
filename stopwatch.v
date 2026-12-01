//StopWatch: Modulo-60 Counter
module stopwatch(
    input clk,
    input rst,
    input en,
    output [5:0] state     //6-bits to represent the highest number 59
);

    wire T0, T1, T2, T3, T4, T5;
    wire S59;
    wire D0, D1, D2, D3, D4, D5;

    assign T0 = en;
    assign T1 = T0 & state[0];
    assign T2 = T1 & state[1];
    assign T3 = T2 & state[2];
    assign T4 = T3 & state[3];
    assign T5 = T4 & state[4];

    assign S59 = state[5] & state[4] & state[3] & state[1] & state[0];

    assign D0 = (S59 & en) ? 1'b0 : (state[0] ^ T0);
    assign D1 = (S59 & en) ? 1'b0 : (state[1] ^ T1);
    assign D2 = (S59 & en) ? 1'b0 : (state[2] ^ T2);
    assign D3 = (S59 & en) ? 1'b0 : (state[3] ^ T3);
    assign D4 = (S59 & en) ? 1'b0 : (state[4] ^ T4);
    assign D5 = (S59 & en) ? 1'b0 : (state[5] ^ T5);

    dff ff0(
        .D(D0),
        .clk(clk),
        .reset(rst),
        .Q(state[0])
    );

    dff ff1(
        .D(D1),
        .clk(clk),
        .reset(rst),
        .Q(state[1])
    );

    dff ff2(
        .D(D2),
        .clk(clk),
        .reset(rst),
        .Q(state[2])
    );

    dff ff3(
        .D(D3),
        .clk(clk),
        .reset(rst),
        .Q(state[3])
    );

    dff ff4(
        .D(D4),
        .clk(clk),
        .reset(rst),
        .Q(state[4])
    );

    dff ff5(
        .D(D5),
        .clk(clk),
        .reset(rst),
        .Q(state[5])
    );

endmodule




