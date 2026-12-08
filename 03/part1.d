import std.stdio;
import std.string;

void main() {
  // Get input map and load it into a 2d array

  // Let n be the number of tree square arrangements found.
  /* For every tile in map: */ {
    // If tile is empty, continue (skip it).

    // Let the position of the current tile be the 'pivot'.

    // Let a be the side length of a potential tree square arrangement. Initialise it to 1.
    /* For ;; */ {
      // If a + pivot.x > width, break.
      // If a + pivot.y > height, break.

      // If tile at (a + pivot.x, pivot.y) is empty, continue.
      // If tile at (pivot.x, a + pivot.y) is empty, continue.
      // If tile at (a + pivot.x, a + pivot.y) is empty, continue.

      // If we've come this far without continuing or breaking,
      // it must mean that we've found a valid tree square arrangement.
      // As such, we increment n.
    }
  }

  // Once all is done, we must communicate the number of found squares to the user.
}
