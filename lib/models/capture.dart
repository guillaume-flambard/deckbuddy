class Capture {
  final String id;
  final String gameId;
  final String type; // screenshot or video
  final String path;
  final DateTime timestamp;

  Capture({
    required this.id,
    required this.gameId,
    required this.type,
    required this.path,
    required this.timestamp,
  });
}
