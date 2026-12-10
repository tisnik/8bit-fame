CC=gcc
#CFLAGS=-Wall -Wextra -std=c99 -pedantic
CFLAGS=-Wall -Wextra -std=c99 -pedantic -Wmissing-prototypes -Wstrict-prototypes -Wold-style-definition

EXENAME=tracer6502

all:	$(EXENAME)

clean:
	rm -f $(EXENAME)
	rm *.o

$(EXENAME):	fake6502.o tracer6502.o
	$(CC) $(LDFLAGS) $^ -o $@

fake6502.o:	fake6502.c fake6502.h
	$(CC) $(CFLAGS) -c -o $@ $<

tracer6502.o:	tracer6502.c tracer6502.h fake6502.h
	$(CC) $(CFLAGS) -c -o $@ $<
