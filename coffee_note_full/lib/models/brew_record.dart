
import 'package:hive/hive.dart';
part 'brew_record.g.dart';

@HiveType(typeId: 0)
class BrewRecord extends HiveObject {
  @HiveField(0)
  String id;
  @HiveField(1)
  String beanName;
  @HiveField(2)
  int score;
  @HiveField(3)
  double coffeeAmount;
  @HiveField(4)
  double waterAmount;
  @HiveField(5)
  int waterTemp;
  @HiveField(6)
  String tool;
  @HiveField(7)
  int brewTime;
  @HiveField(8)
  DateTime createdAt;

  BrewRecord({
    required this.id,
    required this.beanName,
    required this.score,
    required this.coffeeAmount,
    required this.waterAmount,
    required this.waterTemp,
    required this.tool,
    required this.brewTime,
    required this.createdAt,
  });
}
