bool is_prime(int n) {
  if (n < 2) return false;
  if (n == 2) return true;

  var i = 2;
  while (i * i <= n) {
    if (n % i == 0) {
      return false;
    }
    i += 1;
  }
  return true;
}

void main() {
  var found = 0;
  var i = 0;
  while (found < 10_001) {
    i += 1;
    if (is_prime(i)) {
      found += 1;
    }
  }
  print(i);
}
