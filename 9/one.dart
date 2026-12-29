import 'dart:math';

void main() {
  for (var c = 1; c <= 1000; c += 1) {
    for (var b = 1; b <= 1000; b += 1) {
      for (var a = 1; a <= 1000; a += 1) {
        if (a >= b || b >= c) continue;
        if (a + b + c != 1000) continue;
        if (pow(a, 2) + pow(b, 2) == pow(c, 2)) {
          print('$a $b $c');
          print(a * b * c);
        }
      }
    }
  }
}
