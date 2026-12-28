void main() {
  BigInt res = BigInt.from(2).pow(1000);
  var sum = 0;
  while (res != BigInt.zero) {
    sum += (res % BigInt.from(10)).toInt();
    res ~/= BigInt.from(10);
  }
  print(sum);
}
