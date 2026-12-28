import 'dart:math';

int amountOfDividers(int n) {
  int amount = 0;
  for (int i = 1; i <= sqrt(n); i++) {
    if (n % i == 0) {
      if (sqrt(n) == i) {
        amount--;
      }
      amount += 2;
    }
  }
  return amount;
}

int function_n(int n) {
  return n * (n + 1) ~/ 2;
}

void test() {
  for (int i = 1; i < 10; i++) {
    print(
      function_n(i).toString() +
          " : " +
          amountOfDividers(function_n(i)).toString(),
    );
  }
}

void main() {
  test();
  int n = 1;
  while (amountOfDividers(function_n(n)) <= 500) {
    n += 1;
  }
  print(function_n(n));
}
