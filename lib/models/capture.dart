class Capture {
  final String id;
  final String gameId;
  final String type; // screenshot or video
  final String imageUrl;
  final DateTime timestamp;
  final int duration; // in seconds, only for videos
  final String? description;

  Capture({
    required this.id,
    required this.gameId,
    required this.type,
    required this.imageUrl,
    required this.timestamp,
    this.duration = 0,
    this.description,
  });
}
