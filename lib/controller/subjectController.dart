import 'package:get/get.dart';
import 'package:video_player/video_player.dart';
import '../model/subjectModel.dart';
import '../service/apiServices.dart';

class SubjectsController extends GetxController {
  final isLoading = true.obs;
  final videoSection = Rxn<VideoSection>();

  /// Currently playing video
  final currentVideo = Rxn<VideoItem>();

  /// Video player
  VideoPlayerController? videoPlayerController;
  final isVideoReady = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadVideos();
  }

  Future<void> loadVideos() async {
    try {
      isLoading(true);

      final res = await ApiService.get('video_details.php');
      final parsed = VideoResponse.fromJson(res);

      videoSection.value = parsed.videos;

      // Pick first unlocked video
      final firstPlayable = parsed.videos.videos.firstWhere(
        (v) => !v.isLocked,
        orElse: () => parsed.videos.videos.first,
      );

      await playVideo(firstPlayable);
    } finally {
      isLoading(false);
    }
  }

  Future<void> playVideo(VideoItem video) async {
    if (video.isLocked) return;

    currentVideo.value = video;
    isVideoReady(false);

    await videoPlayerController?.dispose();

    videoPlayerController = VideoPlayerController.network(video.videoUrl);

    await videoPlayerController!.initialize();
    videoPlayerController!.play();

    isVideoReady(true);
  }

  void togglePlayPause() {
    final vp = videoPlayerController;
    if (vp == null) return;

    vp.value.isPlaying ? vp.pause() : vp.play();
  }

  @override
  void onClose() {
    videoPlayerController?.dispose();
    super.onClose();
  }
}
