# Verilog RTL and testbenches

[Sibiraj M · RTL & Verification Portfolio](https://github.com/Sibiraj-M/Protocol/blob/main/PORTFOLIO.md) · [LinkedIn](https://www.linkedin.com/in/sibirajmuhunthan/)

Compare two ways to wire a four-bit ripple-carry adder, then inspect how a carry propagates from one stage to the next.

## Run the ripple-carry example

Use Icarus Verilog in Bash from the repository root. Files 050 and 051 define the same module names, so compile one implementation at a time.

```bash
cd '4.combinational circuits_2'
for design in 050.*.v 051.*.v; do
  echo "$design"
  iverilog -g2012 -s rca_tb -o rca "$design" 052.*.v && vvp rca
done
```

The [self-checking testbench](4.combinational%20circuits_2/052.Ripple%20Carry%20Adder%20tb.v) tries all 512 combinations of two four-bit operands and a one-bit carry input. It compares `{carry[3], sum}` against a five-bit reference addition. Both implementations passed separately in Verilator 5.054. The test checks the final result and carry out. It does not check the internal propagation delay.

## Browse by topic

- [Logic gates](1.Gates) with individual testbenches
- [Combinational logic](2.Combinational_Circuits_1) including gate-level and dataflow adders
- [Sequential logic](3.sequential_circuits) including synchronous and asynchronous reset examples
- [Ripple-carry adders and Gray code converters](4.combinational%20circuits_2)

[Protocol designs](https://github.com/Sibiraj-M/Protocol) · [SystemVerilog verification](https://github.com/Sibiraj-M/SystemVerilog-Verification)
