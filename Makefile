CC = virt16cc
AS = virt16as

all: tests use-ubasic

tests: tests.c ubasic.c tokenizer.c
	cat $^ | $(CC) -I. -x c -o tests.a - && $(AS) tests.a -o tests.bin

use-ubasic: use-ubasic.c ubasic.c tokenizer.c
	cat $^ | $(CC) -I. -x c -o use-ubasic.a - && $(AS) use-ubasic.a -o use-ubasic.bin

clean:
	rm -f *.a *.bin *.data *.debug
