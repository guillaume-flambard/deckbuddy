class Game {
  final String id;
  final String title;
  final String thumbnailUrl;
  final bool isInstalled;
  final double? playtime;
  final String? lastPlayed;
  final String? genre;

  Game({
    required this.id,
    required this.title,
    required this.thumbnailUrl,
    required this.isInstalled,
    this.playtime,
    this.lastPlayed,
    this.genre,
  });
}
