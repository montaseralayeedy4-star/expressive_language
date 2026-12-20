import 'package:confetti/confetti.dart';
import 'package:expressive_language/services/audio_service.dart';
import 'package:expressive_language/shared/app_sizes.dart';
import 'package:expressive_language/shared/constant_lists.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../shared/shared_widgets.dart';

class NamingActivityScreen extends StatefulWidget {
  const NamingActivityScreen({super.key, this.pageIndex = 0});

  final int pageIndex;

  @override
  State<NamingActivityScreen> createState() => _NamingActivityScreenState();
}

class _NamingActivityScreenState extends State<NamingActivityScreen> {
  // late AudioPlayer _audioPlayer;
  late ConfettiController _confettiController;

  // bool _isAudioLoaded = false;
  int _currentImageIndex = 0;

  List<String> models = [];

  @override
  void initState() {
    super.initState();
    _chosenList();
    // Initialize the AudioPlayer with the first audio file in the list
    // _audioPlayer = AudioPlayer();
    // _loadAudio();

    // Initialize the ConfettiController
    _confettiController =
        ConfettiController(duration: const Duration(seconds: 3));
  }

  @override
  void dispose() {
    // _audioPlayer.dispose();
    _confettiController.dispose();
    super.dispose();
  }

  // Function to change the image and audio
  void _imageAndAudioBack() async {
    await AudioService.stopAudio();

    setState(() {
      _currentImageIndex = (_currentImageIndex - 1) % models.length;
    });
  }

  // Function to change the image and audio
  void _changeImageAndAudio() async {
    await AudioService.stopAudio();

    setState(() {
      _currentImageIndex = (_currentImageIndex + 1) % models.length;
    });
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
    switch (widget.pageIndex) {
      case 0:
        models = ConstantLists.namingBodyParts;
        break;
      case 1:
        models = ConstantLists.namingFood;
        break;
      case 2:
        models = ConstantLists.namingTransportation;
        break;
      case 3:
        models = ConstantLists.namingVegetables;
        break;
      case 4:
        models = ConstantLists.namingAnimals;
        break;
      case 5:
        models = ConstantLists.namingBirds;
        break;
      case 6:
        models = ConstantLists.namingFruits;
        break;
      case 7:
        models = ConstantLists.namingClothes;
        break;
      case 8:
        models = ConstantLists.namingHomeApplications;
        break;
      case 9:
        models = ConstantLists.namingKitchenTools;
        break;
      case 10:
        models = ConstantLists.namingColors;
        break;
      case 11:
        models = ConstantLists.namingVerbs;
        break;
      case 12:
        models = ConstantLists.namingHomeFurniture;
        break;
      case 13:
        models = ConstantLists.namingRegularPlural;
        break;
      case 14:
        models = ConstantLists.namingMaleAndFemale;
        break;
      case 15:
        models = ConstantLists.namingJobs;
        break;
      case 16:
        models = ConstantLists.namingDrinks;
        break;
      case 17:
        models = ConstantLists.namingEmotions;
        break;

      case 18:
        models = ConstantLists.namingMAndFemale;
        break;
    }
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
                              iconImage(imgUrl: "next_orange", w: 50, h: 50)),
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
                      child: iconImage(imgUrl: "next_orange", w: 50, h: 50),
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
