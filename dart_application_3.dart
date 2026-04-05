void main() {

  print("Задание 1:");
  print(formatName("Григорий", "Розанов"));
  print(formatName("Мирон", "Пономарев", "Савельевич"));
  print("");

  print("Задание 2:");
  print(calculate(7, 3, "+"));
  print(calculate(15, 5, "-"));
  print(calculate(4, 6, "*"));
  print(calculate(20, 4, "/"));
  print(calculate(9, 0, "/"));
  print("");

  print("Задание 3:");
  countSigns([-10, 0, 5, 8, -3, 0, 12, -1]);
  print("");

  print("Задание 4:");
  var squared = transformList([2, 4, 6], (x) => x * x);
  print(squared);

  var plusFive = transformList([1, 2, 3], (x) => x + 5);
  print(plusFive);
  print("");

  print("Задание 5:");
  print(sumDigits(987));
}

String formatName(String firstName, String lastName, [String? middleName]) {
  if (middleName == null) {
    return "$lastName $firstName";
  }
  return "$lastName $firstName $middleName";
}

double? calculate(double a, double b, String operation) {
  switch (operation) {
    case "+":
      return a + b;
    case "-":
      return a - b;
    case "*":
      return a * b;
    case "/":
      if (b == 0) return null;
      return a / b;
    default:
      return null;
  }
}

void countSigns(List<int> numbers) {
  int positive = 0;
  int negative = 0;
  int zero = 0;

  for (var n in numbers) {
    if (n > 0) {
      positive++;
    } else if (n < 0) {
      negative++;
    } else {
      zero++;
    }
  }

  print("Положительные: $positive");
  print("Отрицательные: $negative");
  print("Нули: $zero");
}

List<int> transformList(List<int> list, int Function(int) transformer) {
  return list.map((e) => transformer(e)).toList();
}

int sumDigits(int n) {
  if (n < 10) {
    return n;
  }
  return n % 10 + sumDigits(n ~/ 10);
}