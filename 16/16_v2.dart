// 1    2^0 -> >> 0
// 10   2^1 -> >> 1
// 100  2^2 -> >> 2

void main() {
  var res = BigInt.one << 1000;
  final ten = BigInt.from(10);
  var sum = 0;

  while (res > BigInt.zero) {
    sum += (res % ten).toInt();
    res ~/= ten;
  }

  print(sum);
}
