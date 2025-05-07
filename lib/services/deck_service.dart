import 'package:connection/connection.dart';
import '../models/game.dart';
import '../models/capture.dart';

class DeckService {
  final String _host;
  final int _port;
  final String _username;
  final String _password;

  DeckService({
    required String host,
    required int port,
    required String username,
    required String password,
  })  : _host = host,
        _port = port,
        _username = username,
        _password = password;

  Future<List<Game>> getGames() async {
    try {
      final connection = await SSHConnection.connect(
        host: _host,
        port: _port,
        username: _username,
        password: _password,
      );

      // TODO: Implement game listing
      await connection.close();
      
      return [];
    } catch (e) {
      print('Error connecting to Deck: $e');
      rethrow;
    }
  }

  Future<List<Capture>> getCaptures() async {
    // TODO: Implement capture listing
    return [];
  }

  Future<void> captureScreenshot(String gameId) async {
    // TODO: Implement screenshot capture
  }

  Future<void> recordVideo(String gameId) async {
    // TODO: Implement video recording
  }
}
