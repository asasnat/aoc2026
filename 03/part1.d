import std.stdio;
import std.string;

void main() {
  // Get input map and load it into a 2d array
  auto f = File("03/input.txt");
  size_t width = void, height = void;
  bool[][] map = void; // False means clear, true means there's a tree there.

  {
    string[] strMap;
    foreach (string line; lines(f)) {
      strMap ~= chomp(line);
    }

    width = strMap[0].length;
    height = strMap.length;

    map = new bool[][](height, width);
    foreach (size_t j; 0..height)
      foreach (size_t i; 0..width) {
        map[j][i] = strMap[j][i] == '#';
      }
  }

  // Let n be the number of tree square arrangements found.
  int n = 0;
  /* For every tile in map: */
  foreach (size_t j; 0..height)
    foreach (size_t i; 0..width) {
      bool tile = map[j][i];
      // If tile is empty, continue (skip it).
      if (!tile) continue;

      // Let the position of the current tile be the 'pivot'.
      size_t pivotX = i;
      size_t pivotY = j;

      // Let a be the side length of a potential tree square arrangement. Initialise it to 1.
      size_t a = 1;
      for (;;){
        if (a + pivotX >= width) break;
        if (a + pivotY >= height) break;

        if (!map[pivotY][a + pivotX]) continue;
        if (!map[a + pivotY][pivotX]) continue;
        if (!map[a + pivotY][a + pivotX]) continue;

        // If we've come this far without continuing or breaking,
        // it must mean that we've found a valid tree square arrangement.
        // As such, we increment n.
        n++;
      }
    }

  // Once all is done, we must communicate the number of found squares to the user.
  writefln("%d", n);
}
