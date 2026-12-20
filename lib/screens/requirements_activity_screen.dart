import 'package:confetti/confetti.dart';
import 'package:expressive_language/services/audio_service.dart';
import 'package:expressive_language/shared/app_sizes.dart';
import 'package:expressive_language/shared/constant_lists.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../shared/shared_widgets.dart';

class RequirementsActivityScreen extends StatefulWidget {
  const RequirementsActivityScreen({super.key, this.categoryIndex=0,this.pageIndex = 0});

  final int pageIndex;
  final int categoryIndex;

  @override
  State<RequirementsActivityScreen> createState() =>
      _RequirementsActivityScreenState();
}

class _RequirementsActivityScreenState
    extends State<RequirementsActivityScreen> {
  // late AudioPlayer _audioPlayer;
  late ConfettiController _confettiController;
  // bool _isAudioLoaded = false;
  int _currentImageIndex = 0;

  List<String> models = [];

  @override
  void initState() {
    super.initState();
    _chosenList();

    // AudioService.playAudio(audioPath: models[_currentImageIndex]);

    // Initialize the ConfettiController
    _confettiController =
        ConfettiController(duration: const Duration(seconds: 3));
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  // Function to change the image and audio
  void _changeImageAndAudio() async {
    await AudioService.stopAudio();

    setState(() {
      _currentImageIndex = (_currentImageIndex + 1) % models.length;
    });
    // await AudioService.playAudio(audioPath: models[_currentImageIndex]);
  }
  void _imageAndAudioBack() async {
    await AudioService.stopAudio();

    setState(() {
      _currentImageIndex = (_currentImageIndex - 1) % models.length;
    });

    // await AudioService.playAudio(audioPath: models[_currentImageIndex]);

  }
  void _back() async {
    await AudioService.stopAudio();
    Get.back();
  }

  // Function to show confetti
  void _showConfetti() async {
    _confettiController.play();
    await AudioService.playAudio(audioPath: "cheers");
    // playAudio("cheers");
  }

  _chosenList() {
    if(widget.categoryIndex==0){
      switch(widget.pageIndex){
        case 0:
          models = ConstantLists.foodA;
          break;
        case 1:
          models = ConstantLists.foodB;
          break;
        case 2:
          models=ConstantLists.foodC;
          break;
        case 3:
          models=ConstantLists.foodD;
          break;
        case 4:
          models=ConstantLists.foodE;
          break;
      }
    }else if(widget.categoryIndex==1){
      switch(widget.pageIndex){
        case 0:
          models = ConstantLists.drinkA;
          break;
        case 1:
          models = ConstantLists.drinkB;
          break;
        case 2:
          models=ConstantLists.drinkC;
          break;
        case 3:
          models=ConstantLists.drinkD;
          break;
      }
    }else if(widget.categoryIndex==2){
      switch(widget.pageIndex){
        case 0:
          models = ConstantLists.gameA;
          break;
        case 1:
          models = ConstantLists.gameB;
          break;
        case 2:
          models=ConstantLists.gameC;
          break;
        case 3:
          models=ConstantLists.gameD;
          break;
        case 4:
          models=ConstantLists.gameE;
          break;
        case 5:
          models=ConstantLists.gameF;
          break;
        case 6:
          models=ConstantLists.gameG;
          break;
      }
    }else if(widget.categoryIndex==3){
      switch(widget.pageIndex){
        case 0:
          models = ConstantLists.needA;
          break;
        case 1:
          models = ConstantLists.needB;
          break;
        case 2:
          models=ConstantLists.needC;
          break;
        case 3:
          models=ConstantLists.needD;
          break;
        case 4:
          models=ConstantLists.needE;
          break;
        case 5:
          models=ConstantLists.needF;
          break;
        case 6:
          models=ConstantLists.needG;
          break;
        case 7:
          models=ConstantLists.needH;
          break;
      }
    }else if(widget.categoryIndex==4){
      switch(widget.pageIndex){
        case 0:
          models = ConstantLists.placeA;
          break;
        case 1:
          models = ConstantLists.placeB;
          break;
        case 2:
          models=ConstantLists.placeC;
          break;
        case 3:
          models=ConstantLists.placeD;
          break;
        case 4:
          models=ConstantLists.placeE;
          break;
        case 5:
          models=ConstantLists.placeF;
          break;
      }
    }
    // else if(widget.categoryIndex==5){
    //   switch(widget.pageIndex){
    //     case 0:
    //       models = ConstantLists.buyA;
    //       break;
    //     case 1:
    //       models = ConstantLists.buyB;
    //       break;
    //     case 2:
    //       models=ConstantLists.buyC;
    //       break;
    //     case 3:
    //       models=ConstantLists.buyD;
    //       break;
    //   }
    // }
    else if(widget.categoryIndex==5){
      switch(widget.pageIndex){
        case 0:
          models = ConstantLists.helpA;
          break;
        case 1:
          models = ConstantLists.helpB;
          break;
        case 2:
          models=ConstantLists.helpC;
          break;
        case 3:
          models=ConstantLists.helpD;
          break;
      }
    }else if(widget.categoryIndex==6){
      switch(widget.pageIndex){
        case 0:
          models = ConstantLists.movieA;
          break;
        case 1:
          models = ConstantLists.movieB;
          break;
        case 2:
          models=ConstantLists.movieC;
          break;
        case 3:
          models=ConstantLists.movieD;
          break;
      }
    }

    // switch (widget.pageIndex) {
    //   case 0:
    //     models = ConstantLists.requirementsFood;
    //     break;
    //   case 1:
    //     models = ConstantLists.requirementsDrink;
    //     break;
    //   case 2:
    //     models = ConstantLists.requirementsGame;
    //     break;
    //   case 3:
    //     models = ConstantLists.requirementsNeed;
    //     break;
    //   case 4:
    //     models = ConstantLists.requirementsPlace;
    //     break;
    //   case 5:
    //     models = ConstantLists.requirementsBuy;
    //     break;
    //   case 6:
    //     models = ConstantLists.requirementsHelp;
    //     break;
    //   case 7:
    //     models = ConstantLists.requirementsMovie;
    //     break;
    // }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(AppSizes.s20),
        child: Stack(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    GestureDetector(
                      key: UniqueKey(),
                      onTap: _imageAndAudioBack,
                      child:RotatedBox(
                          quarterTurns: 2,
                          child:
                          iconImage(imgUrl: "next_green", w: 50, h: 50)),
                    ),
                  ],
                ),


                // if (_isAudioLoaded)
                GestureDetector(
                  onTap: () async {
                    await AudioService.playAudio(
                        audioPath: models[_currentImageIndex]);
                  },
                  child: Image.asset(
                    "assets/images/${models[_currentImageIndex]}.png",
                    width: AppSizes.s300,
                    height: AppSizes.s300,
                    fit: BoxFit.fill,
                  ),
                ),
                // else
                //   const CircularProgressIndicator(),
                // Show loader until audio is loaded

                sb(h: 20),

                // // Repeat Audio Button
                // GestureDetector(
                //     onTap: _repeatAudio,
                //     child: iconImage(
                //         imgUrl: "speaker", w: AppSizes.s80, h: AppSizes.s80)),
                // sb(h: AppSizes.s26),
                // Text(
                //   models[_currentImageIndex].,
                //   style: const TextStyle(
                //       fontSize: AppSizes.s20, fontWeight: FontWeight.bold),
                // ),

                const Spacer(),
                // Push buttons to the bottom

                // Buttons at the bottom with space between them
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Show Confetti Button
                    GestureDetector(
                      onTap: () {
                        Get.dialog(
                          Dialog(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(AppSizes.s50),
                              child:
                                  iconImage(imgUrl: "Bonbon", w: 130, h: 130),
                            ),
                          ),
                        );
                      },
                      child: iconImage(imgUrl: "star"),
                    ),
                    // Show Confetti Button
                    GestureDetector(
                      onTap: _showConfetti,
                      child: iconImage(imgUrl: "box"),
                    ),

                    // Change Video Button
                    GestureDetector(
                        onTap: _back, child: iconImage(imgUrl: "home")),
                    // Change Video Button
                    GestureDetector(
                      onTap: _changeImageAndAudio,
                      child: iconImage(imgUrl: "next_green", w: 50, h: 50),
                    ),
                  ],
                ),
              ],
            ),
            // Confetti widget
            Align(
              alignment: Alignment.topCenter,
              child: ConfettiWidget(
                confettiController: _confettiController,
                blastDirectionality: BlastDirectionality.explosive,
                shouldLoop: false,
                colors: const [
                  Colors.red,
                  Colors.blue,
                  Colors.green,
                  Colors.orange
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
