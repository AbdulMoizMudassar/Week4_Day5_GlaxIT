void main() {
  List<Map<String, String>> students = [
    {
      "name": "Ali",
      "course": "Flutter",
    },
    {
      "name": "Ahmed",
      "course": "Dart",
    },
    {
      "name": "Usman",
      "course": "Flutter",
    },
    {
      "name": "Hassan",
      "course": "Dart",
    },
  ];

  print("Total Students: ${students.length}");

  for (Map<String, String> student in students) {
    print("Name: ${student["name"]}");
    print("Course: ${student["course"]}");
    print("----------------");
  }
}