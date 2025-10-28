import 'dart:io';

void main() {
  // === STRING MANIPULATION ===
  print("Name the manipulation");
  String input = stdin.readLineSync() ?? "";

  // Concatenation
  String concatenated = input + " - Dart Programming";

  // Interpolation
  String interpolated = "You entered: $input";

  // Substring Extraction
  String substring = input.length >= 3 ? input.substring(0, 3) : input;

  // Case Conversion
  String upperCase = input.toUpperCase();
  String lowerCase = input.toLowerCase();

  // Reverse String
  String reversed = input.split('').reversed.join();

  // Length
  int length = input.length;

  print("\n--- String Manipulation ---");
  print("Concatenated: $concatenated");
  print("Interpolated: $interpolated");
  print("Substring (first 3 chars): $substring");
  print("Uppercase: $upperCase");
  print("Lowercase: $lowerCase");
  print("Reversed: $reversed");
  print("Length: $length");

  // === COLLECTIONS ===
  List<String> stringList = [input, reversed, upperCase];
  Set<String> uniqueStrings = {input, upperCase, lowerCase};
  Map<String, dynamic> stringInfo = {
    'original': input,
    'reversed': reversed,
    'length': length,
  };

  print("\n--- Collections ---");
  print("List: $stringList");
  print("Set (unique values): $uniqueStrings");
  print("Map: $stringInfo");

  // Adding and removing elements
  stringList.add("Extra String");
  uniqueStrings.add("Another Value");
  stringInfo['timestamp'] = DateTime.now().toString();

  // Iterating
  print("\nIterating over List:");
  for (var item in stringList) {
    print("- $item");
  }

  print("\nIterating over Set:");
  uniqueStrings.forEach((item) => print("- $item"));

  print("\nIterating over Map:");
  stringInfo.forEach((key, value) => print("$key: $value"));

  // === DATE AND TIME ===
  DateTime now = DateTime.now();
  DateTime future = now.add(Duration(days: 10));
  DateTime past = now.subtract(Duration(days: 7));
  Duration difference = future.difference(past);

  print("\n--- Date and Time ---");
  print("Current: $now");
  print("10 days later: $future");
  print("7 days ago: $past");
  print("Difference between future and past: ${difference.inDays} days");

  // === FILE HANDLING ===
  try {
    // Write data to a file
    File outputFile = File('output.txt');
    String fileData =
        "Input: $input\nReversed: $reversed\nLength: $length\nTimestamp: $now\n";
    outputFile.writeAsStringSync(fileData, mode: FileMode.append);
    print("\nData saved to 'output.txt'.");

    // Read data from file
    String readData = outputFile.readAsStringSync();
    print("\n--- File Content ---");
    print(readData);
  } catch (e) {
    print("Error handling file: $e");
  }

  // === COMBINED APPLICATION ===
  print("\n--- Final Summary ---");
  print("You entered '$input' on ${now.toLocal()}");
  print("Results saved to file successfully!");
}
