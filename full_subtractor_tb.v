`timescale 1ns / 1ps
module full_subtractor_tb;
reg a;
reg b;
reg bin;
wire difference;
wire borrow;
full_subtractor dut(
    .a(a),
    .b(b),
    .bin(bin),
    .difference(difference),
    .borrow(borrow)
);

initial begin
a=0; b=0; bin=0; #10;
a=0; b=0; bin=1; #10;
a=0; b=1; bin=0; #10;
a=0; b=1; bin=1; #10;
a=1; b=0; bin=0; #10;
a=1; b=0; bin=1; #10;
a=1; b=1; bin=0; #10;
a=1; b=1; bin=1; #10;
$finish;
end
endmodule