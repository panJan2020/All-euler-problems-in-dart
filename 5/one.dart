int nwd(int a, int b) {
  while (b != 0) {
    int temp = a;
    a = b;
    b = temp % b;
  }
  return a;
}

int nww(int a, int b) {
  return (a * b) ~/ nwd(a, b);
}

void main() {
  int res = 1;
  for (int i = 11; i <= 20; i++) {
    res = nww(res, i);
  }
  print(res);
}
