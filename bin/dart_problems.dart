int sumEven(List<int> numbers) {
  int sum = 0;

  for (int number in numbers) {
    if (number % 2 == 0) {
      sum += number;
    }
  }

  return sum;
}

Map<String, int> countWords(List<String> words) {
  Map<String, int> counts = {};

  for (String word in words) {
    counts[word] = (counts[word] ?? 0) + 1;
  }

  return counts;
}
class Student {
  final String name;
  final double gpa;

  Student({required this.name, required this.gpa});

  bool isHonors() {
    return gpa >= 3.5;
  }

  @override
  String toString() {
    return '$name - GPA: $gpa';
  }
}
void main() {
  List<int> numbers = [1, 2, 3, 4, 5, 6];
  print('Sum of even numbers: ${sumEven(numbers)}');

  List<String> words = ['apple', 'banana', 'apple', 'orange', 'banana'];
  print('Word counts: ${countWords(words)}');
    List<Student> students = [
    Student(name: 'Ahmed', gpa: 3.8),
    Student(name: 'Ali', gpa: 3.2),
    Student(name: 'Omar', gpa: 3.9),
    Student(name: 'Khalid', gpa: 3.5),
    Student(name: 'Mohammed', gpa: 2.9),
  ];

  List<Student> honors = students
      .where((student) => student.isHonors())
      .toList();

  honors.sort((a, b) => b.gpa.compareTo(a.gpa));

  print('Honors students:');

  for (Student student in honors) {
    print(student);
  }
}