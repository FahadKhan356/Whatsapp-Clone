import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

const String testVideoUrl =
    'https://www.learningcontainer.com/wp-content/uploads/2020/05/sample-mp4-file.mp4';

class VideoCashedMessage extends StatefulWidget {
  final String videoUrl;
  const VideoCashedMessage({super.key, required this.videoUrl});

  @override
  State<VideoCashedMessage> createState() => _VideoCachedMessageState();
}

class _VideoCachedMessageState extends State<VideoCashedMessage> {
  late VideoPlayerController _videoPlayerController;
  bool isPlay = false;

  @override
  void initState() {
    super.initState();
    print('Initializing Video Player with URL: ${widget.videoUrl}');
    _videoPlayerController =
        VideoPlayerController.networkUrl(Uri.parse(widget.videoUrl))
          ..initialize().then((_) {
            setState(() {
              // Ensure the first frame is shown after the video is initialized
              print('Video Player Initialized');
            });
            _videoPlayerController.setVolume(1);
          }).catchError((error) {
            print('Error initializing video player: $error');
          });
  }

  @override
  void dispose() {
    _videoPlayerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AspectRatio(
        aspectRatio: _videoPlayerController.value.isInitialized
            ? _videoPlayerController.value.aspectRatio
            : 16 / 9,
        child: Stack(
          children: [
            if (_videoPlayerController.value.isInitialized)
              VideoPlayer(_videoPlayerController)
            else
              Center(child: CircularProgressIndicator()),
            Center(
              child: IconButton(
                onPressed: () {
                  setState(() {
                    if (isPlay) {
                      _videoPlayerController.pause();
                    } else {
                      _videoPlayerController.play();
                    }
                    isPlay = !isPlay;
                  });
                },
                icon: Icon(isPlay ? Icons.pause : Icons.play_arrow),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
