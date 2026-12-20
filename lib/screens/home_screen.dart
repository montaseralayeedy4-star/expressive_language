import 'package:expressive_language/shared/app_colors.dart';
import 'package:expressive_language/shared/app_sizes.dart';
import 'package:expressive_language/shared/app_strings.dart';
import 'package:expressive_language/shared/shared_widgets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../models/stage_model.dart';
import 'categories_screen.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final List<StageModel> stages = [
    StageModel(
        title: AppStrings.imitationStage,
        description: AppStrings.imitationStageDesc,
        color: AppColors.blueColor),
    StageModel(
        title: AppStrings.namingStage,
        description: AppStrings.imitationStageDesc,
        color: AppColors.orangeColor),
    StageModel(
        title: AppStrings.requirementsStage,
        description: AppStrings.imitationStageDesc,
        color: AppColors.greenColor),
    StageModel(
        title: AppStrings.buildSentenceStage,
        description: AppStrings.imitationStageDesc,
        color: AppColors.redColor)
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(),
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(vertical: AppSizes.s40),
        itemBuilder: (BuildContext ctx, int index) {
          return GestureDetector(
            onTap: () {
              Get.to(() => CategoriesScreen(stageIndex: index));
            },
            child: Column(
              children: [
                Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(AppSizes.s125),
                    child: Image.asset(
                      width: AppSizes.s100,
                      height: AppSizes.s100,
                      "assets/images/Icon ${index + 1}.png",
                    ),
                  ),
                ),
                Container(
                  alignment: Alignment.bottomCenter,
                  // decoration: BoxDecoration(color: stages[index].color),
                  child: Container(
                      padding: const EdgeInsets.symmetric(
                          vertical: AppSizes.s2, horizontal: AppSizes.s10),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(25),
                          color: stages[index].color),
                      child: Text(
                        stages[index].title,
                        style: const TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold),
                      )),
                )
              ],
            ),
          );
        },
        separatorBuilder: (BuildContext ctx, int index) {
          return sb(h: AppSizes.s30);
          // return myDivider(h: AppSizes.s20);
        },
        itemCount: stages.length,
      ),
    );
  }
}
