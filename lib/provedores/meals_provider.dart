import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meals/data/categoria_ficticia.dart';

final mealsProvider = Provider((ref) {
  return dummyMeals;
});
