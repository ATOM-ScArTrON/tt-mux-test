`default_nettype none

module tt_um_divit_mux4 (
    input  wire [7:0] ui_in,
    output wire [7:0] uo_out,
    input  wire [7:0] uio_in,
    output wire [7:0] uio_out,
    output wire [7:0] uio_oe,
    input  wire       ena,
    input  wire       clk,
    input  wire       rst_n
);
  four_to_one_mux mux (
      .a(ui_in[0]), .b(ui_in[1]), .c(ui_in[2]), .d(ui_in[3]),
      .sel(ui_in[5:4]), .y(uo_out[0])
  );

  assign uo_out[7:1] = 0;   // every output must be driven
  assign uio_out = 0;
  assign uio_oe  = 0;       // bidirectional pins stay inputs
  wire _unused = &{ena, clk, rst_n, ui_in[7:6], uio_in, 1'b0};
endmodule