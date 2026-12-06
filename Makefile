GDCFLAGS = -Og -ggdb

.PHONY : all
all: 01p1

01p1: 01/part1.d
	gdc $(GDCFLAGS) -o 01p1 01/part1.d

# TODO: add clean target
