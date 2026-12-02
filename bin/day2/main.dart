import 'dart:io';

final order = "roygbv".codeUnits;

int computeDistance(int currentChar, int targetChar) {
  int currentPos = order.indexOf(currentChar);
  int targetPos = order.indexOf(targetChar);
  if (targetPos > currentPos) {
    return targetPos - currentPos;
  } else {
    return order.length - currentPos + targetPos;
  }
}

int computeProgramDistance(String program) {
  int currentChar = order[0];
  int totalDistance = 0;
  for (var targetChar in program.codeUnits) {
    totalDistance += computeDistance(currentChar, targetChar);
    currentChar = targetChar;
  }
  return totalDistance;
}

Iterable<int> bestChars(int fromChar) sync* {
  yield fromChar;
  int fromPos = order.indexOf(fromChar);
  for (
    int currentPos = (fromPos - 1) % order.length;
    currentPos != fromPos;
    currentPos = (currentPos - 1) % order.length
  ) {
    yield order[currentPos];
  }
}

String optimizeProgram(String program) {
  var buckets = <int, int>{
    for (var char in order)
      char: program.codeUnits
          .where((programChar) => programChar == char)
          .length,
  };

  int currentChar = order[0];
  List<int> newProgramCodeUnits = <int>[];
  for (int i = 0; i < program.length; i++) {
    for (int bestChar in bestChars(currentChar)) {
      int charAmount = buckets.update(bestChar, (amount) => amount - 1);
      if (charAmount >= 0) {
        newProgramCodeUnits.add(bestChar);
        break;
      }
    }
  }
  return String.fromCharCodes(newProgramCodeUnits);
}

void main() async {
  var program = await File("bin/day2/input.txt").readAsString();
  program = program.trim();

  print("PART 1");
  int totalDistance = computeProgramDistance(program);
  print("Total distance: $totalDistance");

  print("PART 2");
  String optimizedProgram = optimizeProgram(program);
  int optimizedDistance = computeProgramDistance(optimizedProgram);
  print("Optimized distance: $optimizedDistance");
}
