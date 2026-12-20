import 'package:audioplayers/audioplayers.dart';
import 'package:confetti/confetti.dart';
import 'package:expressive_language/models/imitation_model.dart';
import 'package:expressive_language/services/audio_service.dart';
import 'package:expressive_language/shared/app_sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';

import '../shared/shared_widgets.dart';

class ImitationActivityScreen extends StatefulWidget {
  const ImitationActivityScreen(
      {super.key, this.categoryIndex = 0, this.type = "t"});

  final int categoryIndex;
  final String type;

  @override
  State<ImitationActivityScreen> createState() =>
      _ImitationActivityScreenState();
}

class _ImitationActivityScreenState extends State<ImitationActivityScreen> {
  late VideoPlayerController _videoController;
  late ConfettiController _confettiController;
  bool _isInitialized = false;
  int _currentVideoIndex = 0;
  String categoryTitle = "";
  List<ImitationModel> models = [];
  late AudioPlayer _audioPlayer;

  final List<ImitationModel> videoModels0 = [
    ImitationModel(videoUrl: 'assets/videos/constant_sound_1.mp4', text: "أ"),
    ImitationModel(videoUrl: 'assets/videos/constant_sound_2.mp4', text: "ب"),
    ImitationModel(videoUrl: 'assets/videos/constant_sound_3.mp4', text: "ت"),
    ImitationModel(videoUrl: 'assets/videos/constant_sound_4.mp4', text: "ح"),
    ImitationModel(videoUrl: 'assets/videos/constant_sound_5.mp4', text: "س"),
  ];

  final List<ImitationModel> videoModels1 = [
    ImitationModel(videoUrl: 'assets/videos/long_sound_1.mp4', text: "آااا"),
    ImitationModel(videoUrl: 'assets/videos/long_sound_2.mp4', text: "أووو"),
    ImitationModel(videoUrl: 'assets/videos/long_sound_3.mp4', text: "بووو"),
    ImitationModel(videoUrl: 'assets/videos/long_sound_4.mp4', text: "بييي"),
    ImitationModel(videoUrl: 'assets/videos/long_sound_5.mp4', text: "تااا"),
    ImitationModel(videoUrl: 'assets/videos/long_sound_6.mp4', text: "تووو"),
    ImitationModel(videoUrl: 'assets/videos/long_sound_7.mp4', text: "تييي"),
    ImitationModel(videoUrl: 'assets/videos/long_sound_8.mp4', text: "حااا"),
    ImitationModel(videoUrl: 'assets/videos/long_sound_9.mp4', text: "حووو"),
    ImitationModel(videoUrl: 'assets/videos/long_sound_10.mp4', text: "سااا"),
  ];

  final List<ImitationModel> videoModels2 = [
    ImitationModel(
        videoUrl: 'assets/videos/integrated_sound_1.mp4', text: "حر"),
    ImitationModel(
        videoUrl: 'assets/videos/integrated_sound_2.mp4', text: "شر"),
    ImitationModel(
        videoUrl: 'assets/videos/integrated_sound_3.mp4', text: "عم"),
    ImitationModel(
        videoUrl: 'assets/videos/integrated_sound_4.mp4', text: "فم"),
    ImitationModel(
        videoUrl: 'assets/videos/integrated_sound_5.mp4', text: "كل"),
    ImitationModel(
        videoUrl: 'assets/videos/integrated_sound_6.mp4', text: "يد"),
    ImitationModel(
        videoUrl: 'assets/videos/integrated_sound_7.mp4', text: "عن"),
    ImitationModel(
        videoUrl: 'assets/videos/integrated_sound_8.mp4', text: "سد"),
    ImitationModel(
        videoUrl: 'assets/videos/integrated_sound_9.mp4', text: "خد"),
    ImitationModel(
        videoUrl: 'assets/videos/integrated_sound_10.mp4', text: "رن"),
    ImitationModel(
        videoUrl: 'assets/videos/integrated_sound_11.mp4', text: "أو"),
    ImitationModel(
        videoUrl: 'assets/videos/integrated_sound_12.mp4', text: "من"),
  ];

  final List<ImitationModel> imageModels0 = [
    ImitationModel(
        videoUrl: 'assets/videos/environment_sounds_1.mp4',
        text: "environment_sounds_img1"),
    ImitationModel(
        videoUrl: 'assets/videos/environment_sounds_2.mp4',
        text: "environment_sounds_img2"),
    ImitationModel(
        videoUrl: 'assets/videos/environment_sounds_3.mp4',
        text: "environment_sounds_img3"),
    ImitationModel(
        videoUrl: 'assets/videos/environment_sounds_4.mp4',
        text: "environment_sounds_img4"),
    ImitationModel(
        videoUrl: 'assets/videos/environment_sounds_5.mp4',
        text: "environment_sounds_img5"),
    ImitationModel(
        videoUrl: 'assets/videos/environment_sounds_6.mp4',
        text: "environment_sounds_img6"),

    ImitationModel(
        videoUrl: 'assets/videos/environment_sounds_7.mp4',
        text: "environment_sounds_img7"),

    ImitationModel(
        videoUrl: 'assets/videos/environment_sounds_8.mp4',
        text: "environment_sounds_img8"),

    ImitationModel(
        videoUrl: 'assets/videos/environment_sounds_9.mp4',
        text: "environment_sounds_img9"),

    ImitationModel(
        videoUrl: 'assets/videos/environment_sounds_10.mp4',
        text: "environment_sounds_img10"),


  ];

  @override
  void initState() {
    super.initState();
    _chooseModel();
    _audioPlayer = AudioPlayer();
    _loadAudio();

    // Initialize VideoPlayerController with the first video in the list
    _videoController =
        VideoPlayerController.asset(models[_currentVideoIndex].videoUrl)
          ..initialize().then((_) {
            setState(() {
              _isInitialized = true;
            });
            _videoController.play(); // Autoplay the video when it's initialized
          });
    // Initialize the ConfettiController
    _confettiController =
        ConfettiController(duration: const Duration(seconds: 3));
  }

  _chooseModel() {
    if (widget.categoryIndex == 0) {
      categoryTitle = "أصوات متحركة";
      models = videoModels0;
    } else if (widget.categoryIndex == 1) {
      categoryTitle = "أصوات ممدودة";

      models = videoModels1;
    } else if (widget.categoryIndex == 2) {

      categoryTitle = "أصوات البيئة";

      models = imageModels0;


    } else if (widget.categoryIndex == 3) {

      categoryTitle = "أصوات مدمجة";

      models = videoModels2;
    }
  }

  @override
  void dispose() {
    _videoController.dispose();
    _confettiController.dispose();
    super.dispose();
  }

  // Function to repeat the video
  void _repeatVideo() {
    _videoController.seekTo(Duration.zero);
    _videoController.play();
  }

  Future<void> _loadAudio() async {
    await _audioPlayer.setSource(AssetSource("audios/cheers.WAV"));
  }

  // Function to change the video
  void _changeVideo() async {
    await AudioService.stopAudio();

    await _videoController.pause(); // Pause the current video
    await _videoController.dispose();
    setState(() {
      _currentVideoIndex = (_currentVideoIndex + 1) % models.length;
      _videoController =
          VideoPlayerController.asset(models[_currentVideoIndex].videoUrl)
            ..initialize().then((_) {
              setState(() {}); // Update UI after initializing the new video
              _videoController.play();
            });
    });
  }

  // Function to change the image and audio
  void _imageAndAudioBack() async {
    await AudioService.stopAudio();

    await _videoController.pause(); // Pause the current video
    await _videoController.dispose();
    setState(() {
      _currentVideoIndex = (_currentVideoIndex - 1) % models.length;
      _videoController =
      VideoPlayerController.asset(models[_currentVideoIndex].videoUrl)
        ..initialize().then((_) {
          setState(() {}); // Update UI after initializing the new video
          _videoController.play();
        });
    });
  }

  void _back() async {
    await AudioService.stopAudio();

    dispose();
    Get.back();
  }

  void playAudio(String audio) async {
    await _audioPlayer.stop();
    _audioPlayer.play(AssetSource("audios/$audio.WAV"));
  }

  // Function to show confetti
  void _showConfetti() async {
    _confettiController.play();
    await AudioService.playAudio(audioPath: "cheers");
    // playAudio("cheers");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: Container(
      //     padding: const EdgeInsets.symmetric(
      //         vertical: AppSizes.s1, horizontal: AppSizes.s20),
      //     decoration: BoxDecoration(
      //         color: AppColors.blueColor,
      //         borderRadius: BorderRadius.circular(AppSizes.s20)),
      //     child: Text(
      //       categoryTitle,
      //       style: const TextStyle(
      //           color: AppColors.whiteColor, fontWeight: FontWeight.bold),
      //     ),
      //   ),
      //   centerTitle: true,
      //   leading: sb(),
      //   elevation: 0,
      // ),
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
                          iconImage(imgUrl: "next_blue", w: 50, h: 50)),
                    ),
                  ],
                ),
                if (_isInitialized)
                  SizedBox(
                    width: AppSizes.s300,
                    height: AppSizes.s300,
                    child: AspectRatio(
                      aspectRatio: _videoController.value.aspectRatio,
                      child: VideoPlayer(_videoController),
                    ),
                  )
                else
                  const CircularProgressIndicator(),
                // Show loader until video is initialized



                sb(h: AppSizes.s10),

                // Repeat Video Button
                GestureDetector(
                    onTap: _repeatVideo,
                    child: iconImage(
                        imgUrl: "speaker", w: AppSizes.s80, h: AppSizes.s80)),
                sb(h: AppSizes.s26),
                widget.type == "t"
                    ? Text(
                        models[_currentVideoIndex].text,
                        style: const TextStyle(
                            fontSize: AppSizes.s30,
                            fontWeight: FontWeight.bold),
                      )
                    : Image.asset(
                        width: AppSizes.s80,
                        height: AppSizes.s80,
                        "assets/images/${models[_currentVideoIndex].text}.png"),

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
                      onTap: _changeVideo,
                      child: iconImage(imgUrl: "next_blue", w: 50, h: 50),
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
