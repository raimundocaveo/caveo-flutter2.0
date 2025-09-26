import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:video_player/video_player.dart';

class PortraitVideoPlayer extends StatefulWidget {
  final String videoLink;

  const PortraitVideoPlayer({
    Key? key,
    required this.videoLink,
  }) : super(key: key);

  @override
  State<PortraitVideoPlayer> createState() => _PortraitVideoPlayerState();
}

class _PortraitVideoPlayerState extends State<PortraitVideoPlayer> {
  bool _isLoading = true;
  ChewieController? _chewieController;
  late VideoPlayerController _videoPlayerController;

  @override
  void initState() {
    super.initState();
    _initPlayer();
  }

  @override
  void dispose() {
    _chewieController?.dispose();
    _videoPlayerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(8),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: _selectChewieWidget(),
          ),
        ),
      ],
    );
  }

  Widget _selectChewieWidget() {
    if (_isLoading) {
      return const SizedBox(
        height: 452,
        width: double.maxFinite,
        child: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return Column(
      children: [
        Container(
          constraints: const BoxConstraints(minHeight: 452),
          child: AspectRatio(
            aspectRatio: _videoPlayerController.value.aspectRatio,
            child: _chewieController != null
                ? Chewie(controller: _chewieController!)
                : const Center(
                    child: Text(
                      'Vídeo indisponível',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
          ),
        ),
      ],
    );
  }

  Future<void> _initPlayer() async {
    _videoPlayerController = VideoPlayerController.networkUrl(Uri.parse(widget.videoLink));

    await _videoPlayerController.initialize().whenComplete(() {
      if (mounted) setState(() => _isLoading = false);
    });

    _chewieController = ChewieController(
      allowPlaybackSpeedChanging: false,
      videoPlayerController: _videoPlayerController,
      deviceOrientationsAfterFullScreen: [DeviceOrientation.portraitUp],
    );
  }
}
