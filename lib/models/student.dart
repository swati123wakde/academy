class Student {
  String id;
  String name;
  String email;
  String phone;
  String profileImage;
  String grade;
  String stream;
  String joinDate;
  String dateOfBirth;
  String address;
  String parentName;
  String parentPhone;
  double overallProgress;
  int completedCourses;
  int totalCourses;

  Student({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.profileImage,
    required this.grade,
    required this.stream,
    required this.joinDate,
    required this.dateOfBirth,
    required this.address,
    required this.parentName,
    required this.parentPhone,
    required this.overallProgress,
    required this.completedCourses,
    required this.totalCourses,
  });

  // Copy with method for editing
  Student copyWith({
    String? name,
    String? email,
    String? phone,
    String? profileImage,
    String? grade,
    String? stream,
    String? dateOfBirth,
    String? address,
    String? parentName,
    String? parentPhone,
  }) {
    return Student(
      id: id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      profileImage: profileImage ?? this.profileImage,
      grade: grade ?? this.grade,
      stream: stream ?? this.stream,
      joinDate: joinDate,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      address: address ?? this.address,
      parentName: parentName ?? this.parentName,
      parentPhone: parentPhone ?? this.parentPhone,
      overallProgress: overallProgress,
      completedCourses: completedCourses,
      totalCourses: totalCourses,
    );
  }
}