import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CategoryController extends GetxController {
  var categories = <String>[].obs;
  var selectedCategory = "".obs;

  @override
  void onInit() {
    super.onInit();
    loadCategories();
  }

  /// Load saved categories from SharedPreferences
  Future<void> loadCategories() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList("income_categories") ?? ["Salary", "Business", "Other"];
    categories.assignAll(saved);
  }

  /// Save categories to SharedPreferences
  Future<void> saveCategories() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList("income_categories", categories);
  }

  /// Add new category
  Future<void> addCategory(String name) async {
    if (name.trim().isEmpty) return;
    categories.add(name.trim());
    await saveCategories();
  }

  void selectCategory(String name) {
    selectedCategory.value = name;
  }
}
