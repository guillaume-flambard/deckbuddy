class Game {
  final String id;
  final String title;
  final String? coverUrl;
  final double? playtime;

  Game({
    required this.id,
    required this.title,
    this.coverUrl,
    this.playtime,
  });
}
