GDCFLAGS = -Og -ggdb

.PHONY : all
all: 01p1 02p1 03p1

01p1: 01/part1.d
	gdc $(GDCFLAGS) -o 01p1 01/part1.d

02p1: 02/part1.d
	gdc $(GDCFLAGS) -o 02p1 02/part1.d

03p1: 03/part1.d
	gdc $(GDCFLAGS) -o 03p1 03/part1.d

# TODO: add clean target
