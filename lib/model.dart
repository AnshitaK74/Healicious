import 'package:hive/hive.dart';

part 'model.g.dart'; // will be generated

@HiveType(typeId: 0)
class Recipe extends HiveObject {
  @HiveField(0)
  String name;

  @HiveField(1)
  String ingredients;

  @HiveField(2)
  String steps;

  @HiveField(3)
  String cuisine;

  @HiveField(4)
  String disease;

  @HiveField(5)
  String tag;

  @HiveField(6)
  bool isSynced; // true if already sent to Firestore

  Recipe({
    required this.name,
    required this.ingredients,
    required this.steps,
    required this.cuisine,
    required this.disease,


    required this.tag,
    this.isSynced = false,
  });
}