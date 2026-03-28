
import 'package:hive/hive.dart';
part 'coffee_bean.g.dart';

@HiveType(typeId: 1)
class CoffeeBean extends HiveObject {
  @HiveField(0)
  String name;
  @HiveField(1)
  double stock;

  CoffeeBean({required this.name, required this.stock});
}
