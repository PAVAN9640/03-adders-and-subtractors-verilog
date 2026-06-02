`timescale 1ns / 1ps
module full_subtractor (
    input  wire a,
    input  wire b,
    input  wire bin,
    output wire difference,
    output wire borrow
);

assign difference = a ^ b ^ bin;
assign borrow =
       (~a & b)
     | (~a & bin)
     | (b & bin);
endmodule