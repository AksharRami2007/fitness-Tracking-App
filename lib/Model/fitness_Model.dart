import 'package:hive/hive.dart';
part 'fitness_Model.g.dart';

@HiveType(typeId: 0)
class FitnessModel {
  @HiveField(0)
  int exersice;

  @HiveField(1)
  int duration;

  @HiveField(2)
  int step;

  @HiveField(3)
  int calories;

  @HiveField(4)
  DateTime date;

  FitnessModel({
    required this.exersice,
    required this.duration,
    required this.step,
    required this.calories,
    required this.date,
  });
}
