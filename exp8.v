module JK_FF(jk, clk, q, qb);
input [1:0] jk;
input clk;
output reg q = 1'b0;   
output reg qb;

always @(posedge clk)
begin
    case (jk)
        2'b00: q = q;        // hold
        2'b01: q = 1'b0;     // reset
        2'b10: q = 1'b1;     // set
        2'b11: q = ~q;       // toggle
    endcase
    qb = ~q;
end
endmodule


module test_jkflipf;
reg [1:0] A;
reg c;
wire x, xb;

JK_FF srff(A, c, x, xb);

// clock generation
initial c = 1'b0;
always #5 c = ~c;     // clock toggles every 5 ns

initial
begin
    $dumpfile("jk_test1.vcd");
    $dumpvars(0, test_jkflipf);

    A = 2'b00; #10;
    A = 2'b01; #10;
    A = 2'b10; #10;
    A = 2'b11; #20;

    $finish;
end
endmodule
