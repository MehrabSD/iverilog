module adder(
    input a,
    input b,
    input cin,
    output s,
    output cout
);
    // Full adder logic
    assign s    = a ^ b ^ cin;
    assign cout = (a & b) | (a & cin) | (b & cin);
endmodule


module test1;
reg a, b, cin;
wire s, cout;

// Instantiate full adder
adder FA(a, b, cin, s, cout);

initial
begin
    $dumpfile("FA1.vcd");
    $dumpvars(0, test1);

    a = 1; b = 1; cin = 0; #5;
    a = 1; b = 1; cin = 1; #5;
    a = 0; b = 1; cin = 0; #5;

    #10 $finish;
end
endmodule
