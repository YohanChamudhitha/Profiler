import 'package:hive/hive.dart';

part 'experience.g.dart';

@HiveType(typeId: 1)
class Experience extends HiveObject {
  @HiveField(0)
  final String company;
  @HiveField(1)
  final String position;
  @HiveField(2)
  final String jobDesc;
  @HiveField(3)
  final DateTime sDate;
  @HiveField(4)
  final DateTime eDate;

  Experience({
    required this.company,
    required this.position,
    required this.jobDesc,
    required this.sDate,
    required this.eDate,
  });
}
