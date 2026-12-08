COMPILER=actionc

execs := \
	color1.xex \
	color2.xex \
	color3.xex \
	drawto_1.xex \
	drawto_2.xex \
	drawto_3.xex \
	hello.xex \
	hello2.xex \
	inc.xex \
	inc_long.xex \
	lsh.xex \
	multiply.xex \
	rsh.xex \
	rtc.xex \
	snowcrash1.xex \
	snowcrash2.xex \
	snowcrash3.xex \
	sprite1.xex \
	sprite2.xex \
	sprite3.xex \
	sprite4.xex \
	sprite5.xex \
	sprite6.xex \
	fill_screen_1.xex \
	fill_screen_2.xex \
	fill_screen_3.xex \
	fill_screen_4.xex \
	fill_screen_5.xex \
	fill_screen_6.xex \
	fill_screen_7.xex \
	fill_screen_8.xex

asms := color1.asm \
	color2.asm \
	color3.asm \
	drawto_1.asm \
	drawto_2.asm \
	drawto_3.asm \
	hello.asm \
	hello2.asm \
	inc.asm \
	inc_long.asm \
	lsh.asm \
	multiply.asm \
	rsh.asm \
	rtc.asm \
	snowcrash1.asm \
	snowcrash2.asm \
	snowcrash3.asm \
	sprite1.asm \
	sprite2.asm \
	sprite3.asm \
	sprite4.asm \
	sprite5.asm \
	sprite6.asm \
	fill_screen_1.asm \
	fill_screen_2.asm \
	fill_screen_3.asm \
	fill_screen_4.asm \
	fill_screen_5.asm \
	fill_screen_6.asm \
	fill_screen_7.asm \
	fill_screen_8.asm

all: $(execs) $(asms)

clean:
	rm -f *.xex
	rm -f *.asm

.PHONY: all clean

fill_screen_5.xex:	fill_screen_5.act
	${COMPILER} --mode optimized --runtime standalone $< --listing fill_screen_5_mad.asm

fill_screen_6.xex:	fill_screen_6.act
	${COMPILER} --mode mir6502 --runtime standalone $< --listing fill_screen_6_mad.asm

%.xex:	%.act
	${COMPILER} --runtime standalone $< --listing $*_mad.asm

%.obj:	%.xex
	tail -c +7 $< | head -c -6 > $@

%.asm:	%.obj
	da65 $< > $@ 
