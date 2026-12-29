bool haveTheSameDigits(int a, int b) {
  var astr = a.toString().split('');
  var bstr = b.toString().split('');

  astr.sort();
  bstr.sort();

  return astr.toString() == bstr.toString();
}

bool isGood(int n) {
  for (int i = 2; i <= 6; i++) {
    if (!haveTheSameDigits(n, n * i)) {
      return false;
    }
  }
  return true;
}

void main() {
  int i = 10;
  while (!isGood(i)) {
    i++;
    print(i);
  }

  print(i);
}
