void main() {
  var res = BigInt.from(1);
  var i = BigInt.from(1);
  final hundred = BigInt.from(100);
  while (i <= hundred) {
    res *= i;
    i += BigInt.one;
  }
  print(
    res
        .toString()
        .split('')
        .map((c) => c.codeUnitAt(0) - '0'.codeUnitAt(0))
        .toList()
        .reduce((a, b) => (a + b)),
  );
}
