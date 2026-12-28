import 'dart:typed_data';

/// Zwraca liczbę startową < [limit] o najdłuższym ciągu Collatza.
int longestCollatzStart(int limit) {
  final cache = Uint32List(limit)..[1] = 1;
  var bestStart = 1;
  var bestLength = 1;

  for (var start = 2; start < limit; start++) {
    var n = start;
    var steps = 0;
    while (n >= start) {
      n = n.isEven ? n >> 1 : 3 * n + 1;
      steps++;
    }

    final length = steps + cache[n];
    cache[start] = length;

    if (length > bestLength) {
      bestLength = length;
      bestStart = start;
    }
  }

  return bestStart;
}

void main() {
  print(longestCollatzStart(1000000));
}
