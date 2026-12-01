import 'dart:convert';
import 'dart:io';

// Stupid version using a big list and sorting
void main() async {
  var stream = File("bin/day1/input.txt").openRead();

  var idsAmounts = <int, int>{};

  await for (String line
      in stream.transform(utf8.decoder).transform(LineSplitter())) {
    int value = int.parse(line);

    idsAmounts.update(value, (am) => am + 1, ifAbsent: () => 1);
  }

  var lowestThreeEntries = idsAmounts.entries.toList(growable: false)
    ..sort((a, b) => Comparable.compare(a.value, b.value));
  var lowestThree = lowestThreeEntries
      .map((entry) => entry.key)
      .take(3)
      .toList();
  print("Lowest three: $lowestThree");

  int finalResult = lowestThree.reduce((a, b) => a * b);
  print("Multiplication result: $finalResult");
}
