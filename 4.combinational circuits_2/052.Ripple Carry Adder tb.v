module rca_tb;
  reg [3:0] a, b;
  reg cin;
  wire [3:0] sum, carry;
  reg [4:0] expected;
  integer i;
  ripple_carry dut(a, b, cin, sum, carry);

  initial begin
    for (i = 0; i < 512; i = i + 1) begin
      {a, b, cin} = i[8:0];
      expected = {1'b0, a} + {1'b0, b} + {4'b0, cin};
      #1;
      if ({carry[3], sum} !== expected)
        $fatal(1, "a=%d b=%d cin=%b expected=%d got=%d", a,b,cin,expected,{carry[3],sum});
    end
    $display("PASS: 512 adder combinations");
    $finish;
  end
endmodule
