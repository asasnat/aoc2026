GDCFLAGS = -Og -ggdb

.PHONY : all
all: 01p1 01p2 02p1

01p1: 01/part1.d
	gdc $(GDCFLAGS) -o 01p1 01/part1.d

01p2: 01/part2.d
	gdc $(GDCFLAGS) -o 01p2 01/part2.d

02p1: 02/part1.d
	gdc $(GDCFLAGS) -o 02p1 02/part1.d

# TODO: add clean target
