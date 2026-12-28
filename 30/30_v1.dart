import 'dart:math';

void main() {
  print(9 * 9 * 9 * 9 * 9 * 5);
  for (int i = 1; i <= 295245; i++) {
    int sumOfPowers = 0;
    int temp = i;
    while (i > 0) {
      sumOfPowers += pow((temp % 10), 5).toInt();
      temp ~/= 10;
    }
    if (sumOfPowers == i) {
      print(i);
    }
  }
}

// 59049
