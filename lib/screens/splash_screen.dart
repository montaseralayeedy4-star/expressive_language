import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  late VideoPlayerController _controller;
  bool _initialized = false;
  bool _error = false;

  @override
  void initState() {
    super.initState();
    _initializeVideo();
  }

  Future<void> _initializeVideo() async {
    try {
      _controller = VideoPlayerController.asset("assets/videos/Intro.mp4");
      
      // On web, autoplay usually requires muting
      await _controller.setVolume(0.0);
      await _controller.initialize();
      
      if (mounted) {
        setState(() {
          _initialized = true;
        });
        
        _controller.play();
        
        _controller.addListener(() {
          if (_controller.value.position >= _controller.value.duration) {
            _navigateToHome();
          }
        });
      }
    } catch (e) {
      debugPrint("Video initialization failed: $e");
      if (mounted) {
        setState(() {
          _error = true;
        });
        // Wait a bit then navigate anyway
        Future.delayed(const Duration(seconds: 2), _navigateToHome);
      }
    }
  }

  void _navigateToHome() {
    if (mounted) {
      Get.offNamed('/home');
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: _initialized
            ? AspectRatio(
                aspectRatio: _controller.value.aspectRatio,
                child: VideoPlayer(_controller),
              )
            : _error 
              ? Image.asset("assets/images/Intro.gif") // Fallback to GIF on error
              : const CircularProgressIndicator(),
      ),
    );
  }
}
