import std.stdio;
import std.conv;
import std.string;
import std.algorithm;

void main() {
  // Associative array. The index is the container ID, the value is the number of that container ID's occurences.
  int[int] crateIDs;

  immutable int NUM_TOP_ENTRIES = 3;
  int[NUM_TOP_ENTRIES] topEntries;

  auto f = File("01/input.txt", "r");

  foreach (string line; lines(f)) {
    int crateID = to!int(chomp(line));
    int occurence = void;

    int* crateEntry = crateID in crateIDs;
    if (crateEntry is null) {
      crateIDs[crateID] = 1;
      occurence = 1;
    } else {
      *crateEntry += 1;
      occurence = *crateEntry;
    }

    for (int i = 0; i < topEntries.length; i++) {
      int* topCrateEntry = topEntries[i] in crateIDs;

      if (topCrateEntry is null) {
        // With how topEntries is structured, there is no way for a null entry
        // to be followed by a non-null entry. As such, we can skip the shifting process
        topEntries[i] = crateID;
        break;
      } else if (topEntries[i] == crateID) {
        // If the current crate ID is already in the top entries, don't duplicate it
        break;
      } else if (occurence < *topCrateEntry) {
        // We need to shift all the proceeding entries by one
        int[NUM_TOP_ENTRIES] tempEntries = topEntries[];
        for (int j = i; j < topEntries.length - 1; j++) {
          auto temp = topEntries[j + 1];
          tempEntries[j + 1] = topEntries[j];

          // If we encounter a duplicate, we must break out.
          // Because of how the data layout works, only one duplicate
          // can exist at any given moment, so this is fine.
          if (temp == crateID) {
            break;
          }
        }

        topEntries[] = tempEntries[];

        // Then we can slot in the new entry
        topEntries[i] = crateID;
        break;
      }
    }
  }

  int result = topEntries[0];
  for (int i = 1; i < topEntries.length; i++) {
    result *= topEntries[i];
  }
  writefln("%d", result);
}
