import 'package:expressive_language/models/stage_categories_model.dart';
import 'package:expressive_language/screens/naming_activity_screen.dart';
import 'package:expressive_language/screens/sub_categories_screen.dart';
import 'package:expressive_language/shared/shared_widgets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../shared/app_colors.dart';
import '../shared/app_sizes.dart';
import 'imitation_activity_screen.dart';

class CategoriesScreen extends StatelessWidget {
  CategoriesScreen({super.key, this.stageIndex = 0});

  final int stageIndex;

  final List<StageCategoriesModel> imitationCategories = [
    StageCategoriesModel(
        title: "أصوات متحركة",
        image: "moving_sounds",
        color: AppColors.blueColor),
    StageCategoriesModel(
        title: "أصوات ممدودة",
        image: "long_sounds",
        color: AppColors.greenColor),
    StageCategoriesModel(
        title: "أصوات البيئة",
        image: "environment_sounds",
        color: AppColors.pinkColor),
    StageCategoriesModel(
        title: "أصوات مدمجة",
        image: "integrated_sounds",
        color: AppColors.orangeColor),
  ];

  final List<StageCategoriesModel> namingCategories = [
    StageCategoriesModel(
        title: "أجزاء الجسم",
        image: "body_parts",
        color: AppColors.orangeColor),
    StageCategoriesModel(
        title: "أطعمة", image: "food", color: AppColors.orangeColor),
    StageCategoriesModel(
        title: "مواصلات",
        image: "transportation",
        color: AppColors.orangeColor),
    StageCategoriesModel(
        title: "خضار", image: "vegetables", color: AppColors.orangeColor),
    StageCategoriesModel(
        title: "حيوانات", image: "animals", color: AppColors.orangeColor),
    StageCategoriesModel(
        title: "طيور", image: "birds", color: AppColors.orangeColor),
    StageCategoriesModel(
        title: "فاكهة", image: "fruits", color: AppColors.orangeColor),
    StageCategoriesModel(
        title: "ملابس", image: "clothes", color: AppColors.orangeColor),
    StageCategoriesModel(
        title: "أجهزة منزلية",
        image: "home_applications",
        color: AppColors.orangeColor),
    StageCategoriesModel(
        title: "أدوات المطبخ",
        image: "kitchen_tools",
        color: AppColors.orangeColor),
    StageCategoriesModel(
        title: "الألوان", image: "colors", color: AppColors.orangeColor),
    StageCategoriesModel(
        title: "الأفعال", image: "verbs", color: AppColors.orangeColor),
    StageCategoriesModel(
        title: "أثاث المنزل",
        image: "home_furniture",
        color: AppColors.orangeColor),
    StageCategoriesModel(
        title: "الجمع المنتظم",
        image: "regular_combination",
        color: AppColors.orangeColor),
    StageCategoriesModel(
        title: "المذكر والمؤنث",
        image: "male_female",
        color: AppColors.orangeColor),
    StageCategoriesModel(
        title: "المهن", image: "jobs", color: AppColors.orangeColor),
    StageCategoriesModel(
        title: "المشروبات", image: "drinks", color: AppColors.orangeColor),
    StageCategoriesModel(
        title: "الانفعالات", image: "emotions", color: AppColors.orangeColor),
    StageCategoriesModel(
        title: "التذكير والتأنيث",
        image: "MAndFemale",
        color: AppColors.orangeColor),
  ];

  final List<StageCategoriesModel> requirementsCategories = [
    StageCategoriesModel(
        title: " ", image: "FoodAll", color: AppColors.greenColor),
    StageCategoriesModel(
        title: " ", image: "DrinkAll", color: AppColors.greenColor),
    StageCategoriesModel(
        title: " ", image: "GameAll", color: AppColors.greenColor),
    StageCategoriesModel(
        title: " ", image: "NeedAll", color: AppColors.greenColor),
    StageCategoriesModel(
        title: " ", image: "PlaceAll", color: AppColors.greenColor),
    StageCategoriesModel(
        title: "", image: "HelpAll", color: AppColors.greenColor),
    StageCategoriesModel(
        title: " ", image: "MovieAll", color: AppColors.greenColor),
  ];

  final List<StageCategoriesModel> buildSentenceCategories = [
    StageCategoriesModel(
        title: " ", image: "WordsA", color: AppColors.greenColor),
    StageCategoriesModel(
        title: " ", image: "WordsB", color: AppColors.greenColor),
  ];

  final List<StageCategoriesModel> categories = [];

  void _chosenScreen(int index) {
    if (stageIndex == 0) {
      if (index == 2) {
        Get.to(() => ImitationActivityScreen(categoryIndex: index, type: "i"));
      } else {
        Get.to(() => ImitationActivityScreen(categoryIndex: index, type: "t"));
      }
    } else if (stageIndex == 1) {
      Get.to(() => NamingActivityScreen(pageIndex: index));
    } else {
      Get.to(() =>
          SubCategoriesScreen(stageIndex: stageIndex, categoryIndex: index));
    }
  }

  void _chosenStage() {
    categories.clear();
    if (stageIndex == 0) {
      categories.addAll(imitationCategories);
    } else if (stageIndex == 1) {
      categories.addAll(namingCategories);
    } else if (stageIndex == 2) {
      categories.addAll(requirementsCategories);
    } else if (stageIndex == 3) {
      categories.addAll(buildSentenceCategories);
    }
  }

  @override
  Widget build(BuildContext context) {
    _chosenStage();
    return Scaffold(
      appBar: AppBar(
        leading: sb(),
      ),
      body: GridView(
        padding: const EdgeInsets.symmetric(vertical: AppSizes.s50),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: stageIndex == 0 ? 1 : 2,
            childAspectRatio: stageIndex == 0 ? 3.5 : 1.5),
        shrinkWrap: true,
        children: categories
            .map((e) => GestureDetector(
                  onTap: () => _chosenScreen(categories.indexOf(e)),
                  child: Column(
                    children: [
                      Center(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(AppSizes.s125),
                          child: Image.asset(
                            width: AppSizes.s100,
                            height: AppSizes.s100,
                            "assets/images/${e.image}.png",
                          ),
                        ),
                      ),
                    ],
                  ),
                ))
            .toList(),
      ),
      floatingActionButton: // Change Video Button
          FloatingActionButton(
        isExtended: true,
        onPressed: () {
          Get.back();
        },
        child: iconImage(imgUrl: "home", w: AppSizes.s100, h: AppSizes.s100),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
