void main() {
  final sum = (BigInt.one << 1000).toString().codeUnits.fold(
    0,
    (acc, code) => acc + code - '0'.codeUnitAt(0),
  );

  print(sum);
}
