uBASIC: a really simple BASIC interpreter (for Virt16)
======================================================

A port of [Adam Dunkels' uBASIC](http://dunkels.com/adam/ubasic/) ([GitHub](https://github.com)) adapted for the **Virt16** virtual machine and its 16×16 console display.

## Dialect & Syntax Notes

This interpreter uses **Adam Dunkels' minimal integer BASIC dialect** (not Yuji Kida's mathematical UBASIC or standard Microsoft/Commodore BASIC). Keep these rules in mind when writing scripts:

* **Lowercase only:** All keywords (`let`, `if`, `then`, `else`, `for`, `to`, `next`, `goto`, `gosub`, `return`, `print`, `end`) and single-letter variables (`a`–`z`) must be lowercase.
* **Integer math only:** Supports `+`, `-`, `*`, `/`, and `%` (modulo). No floating-point numbers, arrays, or bitwise operators (`&`, `|`).
* **Unsigned literals:** Negative numbers (e.g., `-12`) are not parsed by the tokenizer. Use subtraction from zero or positive offsets instead (e.g., `0 - 12` or `x - 10`).
* **Comparison operators:** Supports `=`, `<`, and `>` only (`<>` and `!=` are not supported).
* **Newline behavior (`print`):** Modified for the Virt16 16×16 auto-wrapping console. `print` outputs text or numbers inline without a trailing newline; call `print ""` (an empty string) when you explicitly want a line break.

## Virt16 Example

From this directory, build the bundled example with:

```sh
make
```

Then load the resulting binary into `virt16vm`.

Because there is no filesystem support, uBASIC programs are embedded directly in C as a string (see `use-ubasic.c`). 
Additional sample scripts—including 16×16 console demos-can be found in the `programs/` directory.

## Credits & License

* **Original Author:** [Adam Dunkels](http://dunkels.com/adam/ubasic/) (originally written during ACM/Usenix MobiSys 2006).
* **License:** Released under the open-source 3-clause BSD-style license.
