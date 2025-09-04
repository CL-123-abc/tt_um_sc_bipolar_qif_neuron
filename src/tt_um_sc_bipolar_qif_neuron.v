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

    wire b_input_wire[8:0];
    wire out_count_wire[8:0];
    sc_bi_qif_tto QIF_Neuron(.clk(clk), .rst_n(rst_n), .b_input(b_input_wire), .out_count(out_count_wire));
    
  // All output pins must be assigned. If not used, assign to 0.
  assign ui_in = b_input_wire[7:0];
    assign uio_in[0] = b_input_wire[8];
    assign uo_out[7:0] = out_count_wire[7:0];  
    assign uio_out[7] = out_count_wire[8];
  assign uio_oe[7]  = 1;
  assign uio_oe[0] = 0;

  // List all unused inputs to prevent warnings
    wire _unused = &{ena, uio_oe[6:1], 1'b0}; // uio_oe, uio_out, uio_in

endmodule


//Bipolar SC QIF Neuron Model
module sc_bi_qif_tto(clk, rst_n, b_input, out_count);
input wire clk, rst_n;
input wire [8:0] b_input;
output reg [8:0] out_count;

reg [8:0] int_count;
reg [8:0] lfsr;
reg next_lfsr;
reg add_scbit, mul_scbit, int_scbit, int_scbit_two, add_sel, b_scbit;
    parameter [8:0] LFSR_SEED = (2**9)-1-(2**(9)/7); //Arbitrary seed
    parameter [8:0] FULL_COUNTER = ((2**(9))-1); 
    parameter [8:0] HALF_COUNTER = (2**(9-1)); 

always@(posedge clk or posedge rst_n) begin
    if (rst_n == 0) begin
        int_count <= 0; // Integrator Counter
        
        lfsr <= LFSR_SEED; // LFSR Set seed
        next_lfsr <= 0; // Reset next lfsr value
        add_scbit <= 0;
        mul_scbit <= 0;
        int_scbit <= 0;
        int_scbit_two <= 0;
        add_sel <= 0;
        b_scbit <= 0;
        
        out_count <= 0;
    end
    else begin
        
        //Reset
        //Force a reset when hitting the limit so you dont have to wait for another add = 1
        if (int_count == FULL_COUNTER) begin 
            int_count <= 0;
            next_lfsr <= 0; // Reset next lfsr value, important to keep the lfsr repeating sequences
        end
        else begin
            //LFSR Behavior
            next_lfsr <= lfsr[8] ^ lfsr[5]; //LFSR
            lfsr[8:0] <= {lfsr[7:0], next_lfsr}; // Next LFSR value
            
            //Integrator Behavior
            // Hold a limit so that the counter can go under 0 and reset to full value
            if(add_scbit == 1) begin
                int_count <= int_count + 1'b1;
            end
            else if ((add_scbit == 0) && (int_count != 0)) begin
                int_count <= int_count - 1'b1;
            end
            
            //Comparison to generate sc bits
            //Scrambling assumes there are at least 4 bits.
            add_sel <= (HALF_COUNTER > {lfsr[6:0], lfsr[8], lfsr[7]}); 
            b_scbit <= (b_input > {lfsr[5:0],lfsr[8:6]});
            int_scbit <= (int_count > lfsr[8:0]);
            
            // Multiply and Adding
            mul_scbit <= !(int_scbit ^ int_scbit_two);
            add_scbit <= (add_sel? mul_scbit: b_scbit);
            int_scbit_two <= int_scbit;
           
        end
        
        out_count <= int_count;
    end
end

endmodule

