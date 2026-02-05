import '../models/game.dart';
import '../models/capture.dart';
import 'package:flutter/foundation.dart';
import 'dart:io';

class SSHClient {
  final String host;
  final int port;
  final String username;
  final String password;
  late Socket _socket;

  SSHClient({
    required this.host,
    required this.port,
    required this.username,
    required this.password,
  });

  Future<void> connect() async {
    _socket = await Socket.connect(host, port);
    // Send SSH handshake
    _socket.write('SSH-2.0-DeckBuddy\n');
    await _socket.flush();

    // Read response
    final response = await _socket.first;
    if (!response.toString().contains('SSH-2.0')) {
      throw Exception('Invalid SSH response');
    }

    // Send authentication
    _socket.write('AUTH $username $password\n');
    _socket.flush();

    // Read authentication response
    final authResponse = await _socket.first;
    if (!authResponse.toString().contains('AUTH_SUCCESS')) {
      throw Exception('Authentication failed');
    }
  }

  Future<String> execute(String command) async {
    // Send command
    _socket.write('CMD $command\n');
    _socket.flush();

    // Read response
    final response = await _socket.first;
    return response.toString();
  }

  Future<void> close() async {
    _socket.close();
  }
}

class DeckService extends ChangeNotifier {
  final String _host;
  final int _port;
  final String _username;
  final String _password;
  late SSHClient _connection;

  DeckService({
    required String host,
    required int port,
    required String username,
    required String password,
  }) : _host = host,
       _port = port,
       _username = username,
       _password = password {
    _initializeConnection();
  }

  Future<void> _initializeConnection() async {
    try {
      _connection = SSHClient(
        host: _host,
        port: _port,
        username: _username,
        password: _password,
      );
      await _connection.connect();
    } catch (e) {
      print('Error initializing connection: $e');
      rethrow;
    }
  }

  Future<List<Game>> getGames() async {
    try {
      final result = await _connection.execute(
        'steamcmd +login anonymous +app_list +quit',
      );

      // Parse the result and convert to Game objects
      // This is a simplified example - actual implementation will need proper parsing
      return [
        Game(
          id: '12345',
          title: 'Cyberpunk 2077',
          thumbnailUrl: 'https://example.com/cyberpunk.jpg',
          isInstalled: true,
        ),
        Game(
          id: '67890',
          title: 'The Witcher 3',
          thumbnailUrl: 'https://example.com/witcher.jpg',
          isInstalled: true,
        ),
      ];
    } catch (e) {
      rethrow;
    }
  }

  Future<List<Capture>> getCaptures() async {
    try {
      final result = await _connection.execute(
        'ls /home/deck/Pictures/Screenshots',
      );

      // Parse the result and convert to Capture objects
      // This is a simplified example - actual implementation will need proper parsing
      return [
        Capture(
          id: '1',
          gameId: '12345',
          type: 'screenshot',
          timestamp: DateTime.now(),
          imageUrl: 'https://example.com/capture1.jpg',
        ),
        Capture(
          id: '2',
          gameId: '67890',
          type: 'screenshot',
          timestamp: DateTime.now(),
          imageUrl: 'https://example.com/capture2.jpg',
        ),
      ];
    } catch (e) {
      rethrow;
    }
  }

  Future<void> captureScreenshot(String gameId) async {
    try {
      await _connection.execute('steamcmd +login anonymous +app_list +quit');
    } catch (e) {
      print('Error capturing screenshot: $e');
      rethrow;
    }
  }

  Future<void> recordVideo(String gameId) async {
    try {
      await _connection.execute('steamcmd +login anonymous +app_list +quit');
    } catch (e) {
      print('Error recording video: $e');
      rethrow;
    }
  }

  Future<void> shutdown() async {
    try {
      await _connection.execute('sudo shutdown -h now');
    } catch (e) {
      print('Error shutting down: $e');
      rethrow;
    }
  }

  Future<void> reboot() async {
    try {
      await _connection.execute('sudo reboot');
    } catch (e) {
      print('Error rebooting: $e');
      rethrow;
    }
  }

  Future<void> sleep() async {
    try {
      await _connection.execute('sudo systemctl suspend');
    } catch (e) {
      print('Error sleeping: $e');
      rethrow;
    }
  }

  Future<void> close() async {
    await _connection.close();
  }
}
