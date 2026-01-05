module no(t0,a,b,t1);   // design module
input a,b;
output t0,t1;

wire x1, x2;            // intermediate wires

and a1(x1,a,b);         // x1 = a & b
not n1(t0,x1);          // t0 = ~(a & b)  -> NAND
or  o1(x2,a,b);         // x2 = a | b
not n2(t1,x2);          // t1 = ~(a | b)  -> NOR

endmodule


module testbench;
wire t0,t1;
reg a,b;

no g(t0,a,b,t1);        // instantiate design

initial
begin
    $dumpfile("gates12.vcd");
    $dumpvars(0,testbench);

    a = 1'b0; b = 1'b0; #20;
    a = 1'b0; b = 1'b1; #20;
    a = 1'b1; b = 1'b0; #20;
    a = 1'b1; b = 1'b1; #20;

    $finish;
end

endmodule
