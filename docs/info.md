<!---

This file is used to generate your project datasheet. Please fill in the information below and delete any unused
sections.

You can also include images in this folder and reference them in the markdown. Each image must be less than
512 kb in size, and the combined size of all images must be less than 1 MB.
-->

## How it works

This is a 4-to-1 multiplexer, designed in Hardcaml and converted to Verilog. A 2-bit select signal chooses which of four 1-bit inputs appears on the output.

It is built from three 2-to-1 multiplexers. The first two use `sel[0]` to choose between `a` and `b`, and between `c` and `d`. The third uses `sel[1]` to choose between those two results.

The circuit is purely combinational, so it does not use the clock or reset.

| sel[1] | sel[0] | y |
|--------|--------|---|
| 0      | 0      | a |
| 0      | 1      | b |
| 1      | 0      | c |
| 1      | 1      | d |

## How to test

1. Set the data inputs `a`, `b`, `c` and `d` on `ui[0]` to `ui[3]`.
2. Set the select value on `ui[4]` (`sel[0]`) and `ui[5]` (`sel[1]`).
3. Read the output `y` on `uo[0]`. It should match the input chosen by the table above.

For example, with `ui[5:0] = 010010`, `sel` is 01 and `b` is 1, so `y` is 1.

## External hardware

None.