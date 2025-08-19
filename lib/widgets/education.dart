import 'package:hive/hive.dart';

part 'education.g.dart';

@HiveType(typeId: 0)
class Education extends HiveObject {
  @HiveField(0)
  final String school;

  @HiveField(1)
  final String qualification;

  @HiveField(2)
  final DateTime sDate;

  @HiveField(3)
  final DateTime eDate;

  Education({
    required this.school,
    required this.qualification,
    required this.sDate,
    required this.eDate,
  });
}
