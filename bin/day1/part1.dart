import 'dart:convert';
import 'dart:io';

// Fancy version not resorting to sorting a big list
void main() async {
  var stream = File("bin/day1/input.txt").openRead();

  var idsAmounts = <int, int>{};
  var highestThree = [-1, -1, -1]; // highest is the last

  void sortHighestArray() {
    highestThree.sort(
      (a, b) => Comparable.compare(idsAmounts[a] ?? 0, idsAmounts[b] ?? 0),
    );
  }

  await for (String line
      in stream.transform(utf8.decoder).transform(LineSplitter())) {
    int value = int.parse(line);

    int newAmount = idsAmounts.update(value, (am) => am + 1, ifAbsent: () => 1);
    if (highestThree.contains(value)) {
      // was already in the 3 highest: it will stay here, we just have to sort the array so the order stays right
      sortHighestArray();
    } else if (newAmount > (idsAmounts[highestThree[0]] ?? 0)) {
      // is more frequent than the third highest: will replace the lowest one
      highestThree[0] = value;
      sortHighestArray();
    }
  }

  print("Highest three: $highestThree");

  int finalResult = highestThree.reduce((a, b) => a * b);
  print("Multiplication result: $finalResult");
}
