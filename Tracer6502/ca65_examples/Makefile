execs := background_color.xex

traces := background_color.trace

all: $(execs) $(traces)

clean:
	rm -f *.o
	rm -f *.xex

.PHONY: all clean

%.o: %.asm
	ca65 $< -t atari -o $@ -l $(basename $<)_list.asm --list-bytes 100

%.xex: %.o
	ld65 -C linker.cfg $< -o $@ -m $(basename $<).map

%.trace:	%.xex
	../tracer6502 $< > $@
