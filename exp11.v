module gates(input a, b, output [2:0] y);
    // Combinational logic using continuous assignments
    assign y[2] = a & b;   // AND of a and b
    assign y[1] = a | b;   // OR of a and b
    assign y[0] = ~a;      // NOT of a
endmodule


module gates_tb;
    reg a, b;
    wire [2:0] y;

    // Instantiate the gates module
    gates aon(a, b, y);

    initial
    begin
        $dumpfile("gates_test.vcd");
        $dumpvars(0, gates_tb);

        a = 1'b0; b = 1'b0; #50;   // 00
        a = 1'b0; b = 1'b1; #50;   // 01
        a = 1'b1; b = 1'b0; #50;   // 10
        a = 1'b1; b = 1'b1; #50;   // 11

        $finish;
    end
endmodule
