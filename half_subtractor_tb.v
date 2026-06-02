`timescale 1ns / 1ps
module half_subtractor_tb;
reg a;
reg b;
wire difference;
wire borrow;
half_subtractor dut(
    .a(a),
    .b(b),
    .difference(difference),
    .borrow(borrow)
);

initial begin
a=0; b=0; #10;
a=0; b=1; #10;
a=1; b=0; #10;
a=1; b=1; #10;
$finish;
end
endmodule