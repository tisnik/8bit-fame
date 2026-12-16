COMPILER=actionc

execs := \
	empty.xex \
	color.xex \
	sprite.xex \
	page_cross.xex \
	branches.xex \
	fill_screen_1.xex \
	fill_screen_2.xex \
	fill_screen_3.xex \
	fill_screen_4.xex \
	fill_screen_5.xex \
	fill_screen_6.xex \
	fill_screen_7.xex \
	fill_screen_8.xex \
	fill_screen_9.xex

traces := \
	empty.trace \
	color.trace \
	sprite.trace \
	page_cross.trace \
	branches.trace \
	fill_screen_1.trace \
	fill_screen_2.trace \
	fill_screen_3.trace \
	fill_screen_4.trace \
	fill_screen_5.trace \
	fill_screen_6.trace \
	fill_screen_7.trace \
	fill_screen_8.trace \
	fill_screen_9.trace

all: $(execs) $(traces)

clean:
	rm -f *.xex
	rm -f *.asm
	rm -f *.trace

.PHONY: all clean

fill_screen_5.xex:	fill_screen_5.act
	${COMPILER} --mode optimized --runtime standalone $< --listing fill_screen_5_mad.asm

fill_screen_6.xex:	fill_screen_6.act
	${COMPILER} --mode mir6502 --runtime standalone $< --listing fill_screen_6_mad.asm

%.xex:	%.act
	${COMPILER} --runtime standalone $< --listing $*_mad.asm

%.trace:	%.xex
	../tracer6502 $< > $@
