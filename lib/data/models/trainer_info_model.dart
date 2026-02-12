class TrainerInfoModel {
  final String uid;
  final String name;
  final String email;
  final String photoUrl;
  final String qualification;
  final List<Map<String, dynamic>> certificates;
  final List<Map<String, dynamic>> courses;

  TrainerInfoModel(
      {required this.name,
      required this.email,
      required this.photoUrl,
      required this.qualification,
      required this.certificates,
      required this.courses, required this.uid});
}
