class Course {
  final String id;
  final String title;
  final String description;
  final String instructor;
  final String imageUrl;
  final int totalModules;
  final int completedModules;
  final double rating;
  final int students;
  final List<CourseModule> modules;

  Course({
    required this.id,
    required this.title,
    required this.description,
    required this.instructor,
    required this.imageUrl,
    required this.totalModules,
    required this.completedModules,
    required this.rating,
    required this.students,
    required this.modules,
  });

  double get progress => totalModules > 0 ? (completedModules / totalModules) * 100 : 0;
  bool get isCompleted => completedModules == totalModules;
}

class CourseModule {
  final String id;
  final String title;
  final String description;
  final int duration; // in minutes
  final bool isCompleted;
  final List<String> materials;

  CourseModule({
    required this.id,
    required this.title,
    required this.description,
    required this.duration,
    required this.isCompleted,
    required this.materials,
  });
}
