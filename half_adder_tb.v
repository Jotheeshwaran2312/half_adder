`timescale 1ns/1ps

module half_adder_tb;

    reg A;
    reg B;

    wire Sum;
    wire Carry;

    // Instantiate Half Adder
    half_adder uut (
        .A(A),
        .B(B),
        .Sum(Sum),
        .Carry(Carry)
    );

    initial begin

        // Create VCD file
        $dumpfile("half_adder.vcd");
        $dumpvars(0, half_adder_tb);

        // Display output
        $monitor("A=%b B=%b Sum=%b Carry=%b",
                  A,B,Sum,Carry);

        // Test cases

        A=0; B=0; #10;
        A=0; B=1; #10;
        A=1; B=0; #10;
        A=1; B=1; #10;

        $finish;

    end

endmodule