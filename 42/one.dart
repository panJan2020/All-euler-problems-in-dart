import 'dart:io';

int formula(int x) {
  return x * (x + 1) ~/ 2;
}

bool isNumberTriangle(int n) {
  int i = 1;
  while (formula(i) < n) {
    i += 1;
  }
  return formula(i) == n;
}

bool isTheWordTriangle(String word) {
  var sum = 0;
  for (int i = 0; i < word.length; i++) {
    sum += word.codeUnitAt(i) - 'A'.codeUnitAt(0) + 1;
  }
  return isNumberTriangle(sum);
}

void main() async {
  final scriptDir = File.fromUri(Platform.script).parent.path;
  final file = File('$scriptDir/0042_words.txt');
  String content = "";

  try {
    content = await file.readAsString();
  } catch (e) {
    print('lead error: $e');
  }

  var characters = content.split('","');
  var amount = 0;
  for (final word in characters) {
    if (isTheWordTriangle(word)) {
      amount += 1;
    }
  }
  print(amount);

  for (int i = 1; i <= 10; i++) {
    print(formula(i));
  }

  for (var n in [6, 10, 15, 21, 28, 36, 45, 55]) {
    print(isNumberTriangle(n));
  }
}
