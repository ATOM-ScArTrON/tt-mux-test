module four_to_one_mux (
    d,
    c,
    b,
    a,
    sel,
    y
);

    input d;
    input c;
    input b;
    input a;
    input [1:0] sel;
    output y;

    wire _10;
    wire _11;
    wire _8;
    wire _9;
    wire _7;
    wire _12;
    assign _10 = sel[0:0];
    assign _11 = _10 ? d : c;
    assign _8 = sel[0:0];
    assign _9 = _8 ? b : a;
    assign _7 = sel[1:1];
    assign _12 = _7 ? _11 : _9;
    assign y = _12;

endmodule
