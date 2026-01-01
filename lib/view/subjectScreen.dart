import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';

import '../controller/subjectController.dart';
import '../model/subjectModel.dart';

class SubjectsScreen extends StatelessWidget {
  SubjectsScreen({super.key});

  final SubjectsController controller = Get.put(SubjectsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: const BackButton(),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final section = controller.videoSection.value;
        if (section == null) return const SizedBox();

        return Column(
          children: [
            _videoPlayer(),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Obx(() {
                final video = controller.currentVideo.value;
                if (video == null) return const SizedBox();

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      video.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      video.description,
                      style: const TextStyle(color: Colors.black54),
                    ),
                  ],
                );
              }),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color(0xFFE9F7F8),
                      Color(0xFFF7FEFF),
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: section.videos.length,
                  itemBuilder: (context, index) {
                    final video = section.videos[index];
                    return _videoTile(video);
                  },
                ),
              ),
            ),
          ],
        );
      }),
    );
  }

  Widget _videoPlayer() {
    return Obx(() {
      final VideoPlayerController? vp = controller.videoPlayerController;

      if (vp == null || !controller.isVideoReady.value) {
        return const AspectRatio(
          aspectRatio: 16 / 9,
          child: Center(child: CircularProgressIndicator()),
        );
      }

      return AspectRatio(
        aspectRatio: vp.value.aspectRatio,
        child: Stack(
          alignment: Alignment.center,
          children: [
            VideoPlayer(vp),
            GestureDetector(
              onTap: controller.togglePlayPause,
              child: CircleAvatar(
                radius: 34,
                backgroundColor: Colors.white70,
                child: Icon(
                  vp.value.isPlaying ? Icons.pause : Icons.play_arrow,
                  size: 38,
                  color: Colors.black87,
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: VideoProgressIndicator(
                vp,
                allowScrubbing: true,
                colors: const VideoProgressColors(
                  playedColor: Color(0xFF00BCD4),
                  bufferedColor: Colors.white54,
                  backgroundColor: Colors.black26,
                ),
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _videoTile(VideoItem video) {
    return GestureDetector(
      onTap: () => controller.playVideo(video),
      child: Opacity(
        opacity: video.isLocked ? 0.5 : 1,
        child: Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor:
                    video.isCompleted ? Colors.green : Colors.grey.shade300,
                child: Icon(
                  video.isCompleted
                      ? Icons.check
                      : video.isLocked
                          ? Icons.lock
                          : Icons.play_arrow,
                  color: Colors.white,
                  size: 18,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      video.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      video.description,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.play_circle_outline,
                color: video.isLocked ? Colors.grey : const Color(0xFF4FB3BF),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
