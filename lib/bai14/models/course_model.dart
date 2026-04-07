class Course {
  final String id;
  final String title;
  final String instructor;
  final String description;
  final List<String> lessons;
  final double rating;

  Course({
    required this.id,
    required this.title,
    required this.instructor,
    required this.description,
    required this.lessons,
    required this.rating,
  });
}
