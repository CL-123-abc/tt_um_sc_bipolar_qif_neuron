/*
 * Copyright (c) 2024 Ciecen Lestari
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none

module tt_um_sc_bipolar_qif_neuron (
    input  wire [7:0] ui_in,    // Dedicated inputs
    output wire [7:0] uo_out,   // Dedicated outputs
    input  wire [7:0] uio_in,   // IOs: Input path
    output wire [7:0] uio_out,  // IOs: Output path
    output wire [7:0] uio_oe,   // IOs: Enable path (active high: 0=input, 1=output)
    input  wire       ena,      // always 1 when the design is powered, so you can ignore it
    input  wire       clk,      // clock
    input  wire       rst_n     // reset_n - low to reset
);

    wire [8:0] b_input_wire;
    wire [8:0] out_count_wire;
    sc_bi_qif_tto QIF_Neuron(.clk(clk), .rst_n(rst_n), .b_input(b_input_wire), .out_count(out_count_wire));
    
  // All output pins must be assigned. If not used, assign to 0.
    assign ui_in[7:0] = b_input_wire[7:0];
    assign uio_in[0] = b_input_wire[8];
    assign uo_out[7:0] = out_count_wire[7:0];  
    assign uio_out[7] = out_count_wire[8];
    assign uio_oe[7]  = 1;
    assign uio_oe[0] = 0;

  // List all unused inputs to prevent warnings
    wire _unused = &{ena, uio_oe[6:1], 1'b0}; // uio_oe, uio_out, uio_in

endmodule

