import 'package:expressive_language/models/stage_categories_model.dart';
import 'package:expressive_language/screens/requirements_activity_screen.dart';
import 'package:expressive_language/shared/constant_lists.dart';
import 'package:expressive_language/shared/shared_widgets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../shared/app_sizes.dart';
import 'build_sentence_activity_screen.dart';

class SubCategoriesScreen extends StatelessWidget {
  SubCategoriesScreen({super.key, this.stageIndex = 2, this.categoryIndex = 0});

  final int stageIndex;
  final int categoryIndex;

  final List<StageCategoriesModel> categories = [];

  _chosenScreen(int index) {
    if (stageIndex == 2) {
      Get.to(() => RequirementsActivityScreen(
          categoryIndex: categoryIndex, pageIndex: index));
    } else if (stageIndex == 3) {
      Get.to(() => BuildSentenceActivityScreen(
          categoryIndex: categoryIndex, pageIndex: index));
    }
  }

  void _chosenStage() {
    categories.clear();
    if (stageIndex == 2) {
      switch (categoryIndex) {
        case 0:
          categories.addAll(ConstantLists.getInstance().stage2Category0);

          break;
        case 1:
          categories.addAll(ConstantLists.getInstance().stage2Category1);

          break;
        case 2:
          categories.addAll(ConstantLists.getInstance().stage2Category2);

          break;
        case 3:
          categories.addAll(ConstantLists.getInstance().stage2Category3);

          break;
        case 4:
          categories.addAll(ConstantLists.getInstance().stage2Category4);

          break;
        // case 5:
        //   categories = ConstantLists.getInstance().stage2Category5;
        //
        //   break;
        case 5:
          categories.addAll(ConstantLists.getInstance().stage2Category6);

          break;
        case 6:
          categories.addAll(ConstantLists.getInstance().stage2Category7);
          break;
      }
    } else if (stageIndex == 3) {
      switch (categoryIndex) {
        case 0:
          categories.addAll(ConstantLists.getInstance().stage3Category0);
          break;
        case 1:
          categories.addAll(ConstantLists.getInstance().stage3Category1);
          break;
        // case 2:
        //   categories = ConstantLists.getInstance().stage3Category2;
        //   break;
      }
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
        padding: EdgeInsets.symmetric(
            vertical: AppSizes.s50,
            horizontal: stageIndex == 3 ? AppSizes.s20 : AppSizes.s0),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: stageIndex == 3 ? 1 : 2,
            childAspectRatio: stageIndex == 3 ? 2.5 : 1.5),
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
                            width: stageIndex == 3
                                ? double.infinity
                                : AppSizes.s100,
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
