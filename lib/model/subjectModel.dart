class VideoResponse {
  final VideoSection videos;

  VideoResponse({required this.videos});

  factory VideoResponse.fromJson(Map<String, dynamic> json) {
    return VideoResponse(
      videos: VideoSection.fromJson(json['videos']),
    );
  }
}

class VideoSection {
  final String title;
  final List<VideoItem> videos;

  VideoSection({required this.title, required this.videos});

  factory VideoSection.fromJson(Map<String, dynamic> json) {
    return VideoSection(
      title: json['title'],
      videos:
          (json['videos'] as List).map((e) => VideoItem.fromJson(e)).toList(),
    );
  }
}

class VideoItem {
  final int id;
  final String title;
  final String description;
  final String status;
  final String videoUrl;
  final bool hasPlayButton;

  VideoItem({
    required this.id,
    required this.title,
    required this.description,
    required this.status,
    required this.videoUrl,
    required this.hasPlayButton,
  });

  factory VideoItem.fromJson(Map<String, dynamic> json) {
    return VideoItem(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      status: json['status'],
      videoUrl: json['video_url'],
      hasPlayButton: json['has_play_button'],
    );
  }

  bool get isCompleted => status == 'completed';
  bool get isLocked => status == 'locked';
}
