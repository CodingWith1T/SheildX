class SearchResultModel {
  final String duration;
  final String thumbnail;
  final String title;
  final String videoLink;
  final String views;

  SearchResultModel({
    required this.duration,
    required this.thumbnail,
    required this.title,
    required this.videoLink,
    required this.views,
  });

  factory SearchResultModel.fromJson(Map<String, dynamic> json) {
    return SearchResultModel(
      duration: json['duration'] ?? '',
      thumbnail: json['thumbnail'] ?? '',
      title: json['title'] ?? '',
      videoLink: json['video_link'] ?? '',
      views: json['views'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'duration': duration,
      'thumbnail': thumbnail,
      'title': title,
      'video_link': videoLink,
      'views': views,
    };
  }
}
