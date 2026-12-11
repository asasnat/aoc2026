import std.stdio;
import std.string;

immutable int NUM_WAYPOINT_TYPES = 6;

int waypointToNum(char w) {
  switch (w) {
  case 'r': return 0;
  case 'o': return 1;
  case 'y': return 2;
  case 'g': return 3;
  case 'b': return 4;
  case 'v': return 5;
  default: assert(false);
  }
}

char numToWaypoint(int n) {
  n %= NUM_WAYPOINT_TYPES;
  switch (n) {
  case 0: return 'r';
  case 1: return 'o';
  case 2: return 'y';
  case 3: return 'g';
  case 4: return 'b';
  case 5: return 'v';
  default: assert(false);
  }
}

void main() {
  auto f = File("02/input.txt", "r");

  // rearrange stuff
  string[] rearrangedLines;
  foreach (string line; lines(f)) {
    string chompedLine = chomp(line);
    int[NUM_WAYPOINT_TYPES] commandNums;

    foreach (char c; chompedLine) {
      commandNums[waypointToNum(c)]++;
    }

    string rearrangedLine;
    foreach (int num; 0..commandNums[0]) {
      rearrangedLine ~= numToWaypoint(0);
    }

    for (int i = NUM_WAYPOINT_TYPES-1; i > 0; i--) {
      foreach (int num; 0..commandNums[i]) {
        rearrangedLine ~= numToWaypoint(i);
      }
    }
    rearrangedLines ~= rearrangedLine;
  }

  int pos = 0; // r
  foreach (string line; rearrangedLines) {
    string chompedLine = chomp(line);
    foreach (char c; chompedLine) {
      int target = waypointToNum(c);
      int relPos = pos % NUM_WAYPOINT_TYPES;

      int offset = relPos - target;
      if (target <= relPos) {
        pos += NUM_WAYPOINT_TYPES - offset;
      } else {
        pos -= offset;
      }
    }
  }

  writefln("%d", pos);
}
