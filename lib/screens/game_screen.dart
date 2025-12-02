import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; 
import 'package:sensors_plus/sensors_plus.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({Key? key}) : super(key: key);

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  double playerX = 0; 
  final double playerY = 0.7; 
  final double playerWidth = 0.2; 
  final double playerHeight = 0.1; 

  List<Obstacle> obstacles = []; 
  int score = 0;
  
  bool isPlaying = false; 
  bool isGameOver = false; 


  Timer? gameLoopTimer;
  Timer? obstacleSpawnTimer;

  StreamSubscription? _sensorSubscription;

  @override
  void initState() {
    super.initState();
    // Kunci orientasi
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    
    _initSensor();
  }

  @override
  void dispose() {
    _sensorSubscription?.cancel();
    gameLoopTimer?.cancel();
    obstacleSpawnTimer?.cancel();
    // Kembalikan orientasi
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    super.dispose();
  }

  void _initSensor() {
    _sensorSubscription = accelerometerEventStream(
      samplingPeriod: SensorInterval.gameInterval,
    ).listen(
      (AccelerometerEvent event) {
        if (!isPlaying || isGameOver) return; 
        
        setState(() {
          playerX = event.x / -9.8; 
          playerX = playerX.clamp(-0.9, 0.9);
        });
      },
      onError: (e) { print("Error sensor: $e"); },
      cancelOnError: true,
    );
  }

  void _startGame() {
    setState(() {
      playerX = 0;
      obstacles.clear();
      score = 0;
      isGameOver = false;
      isPlaying = true;
    });

    gameLoopTimer = Timer.periodic(const Duration(milliseconds: 30), (timer) {
      if (isGameOver) { timer.cancel(); return; }
      _updateGame();
    });

    obstacleSpawnTimer = Timer.periodic(const Duration(milliseconds: 1500), (timer) {
      if (isGameOver) { timer.cancel(); return; }
      _spawnObstacle();
    });
  }

  void _updateGame() {
    setState(() {
      score++;
      for (var obstacle in obstacles) { obstacle.y += 0.02; }
      obstacles.removeWhere((obstacle) => obstacle.y > 1.2);
      _checkCollisions();
    });
  }

  void _spawnObstacle() {
    final random = Random();
    final obstacleX = (random.nextDouble() * 1.8) - 0.9; 
    final obstacleWidth = 0.2 + random.nextDouble() * 0.3; 

    obstacles.add(
      Obstacle(
        x: obstacleX,
        y: -1.2, 
        width: obstacleWidth,
        height: 0.1, 
      ),
    );
  }

  void _checkCollisions() {
    final playerLeft = playerX - (playerWidth / 2);
    final playerRight = playerX + (playerWidth / 2);
    final playerTop = playerY - (playerHeight / 2);
    final playerBottom = playerY + (playerHeight / 2);

    for (var obstacle in obstacles) {
      final obstacleLeft = obstacle.x - (obstacle.width / 2);
      final obstacleRight = obstacle.x + (obstacle.width / 2);
      final obstacleTop = obstacle.y - (obstacle.height / 2);
      final obstacleBottom = obstacle.y + (obstacle.height / 2);

      if (playerRight > obstacleLeft &&
          playerLeft < obstacleRight &&
          playerBottom > obstacleTop &&
          playerTop < obstacleBottom) {
        _gameOver();
        break;
      }
    }
  }

  void _gameOver() {
    setState(() { 
      isGameOver = true; 
      isPlaying = false; 
    });
    gameLoopTimer?.cancel();
    obstacleSpawnTimer?.cancel();

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Game Over!"),
          content: Text("Skor Anda: $score"),
          actions: <Widget>[
            TextButton(
              child: const Text("Main Lagi"),
              onPressed: () {
                Navigator.of(context).pop();
                _startGame();
              },
            ),
            TextButton(
              child: const Text("Keluar"),
              onPressed: () {
                Navigator.of(context).pop(); 
                setState(() {
                  playerX = 0;
                  obstacles.clear();
                  score = 0;
                });
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final primaryColor = Theme.of(context).primaryColor;

    return Scaffold(
      backgroundColor: Colors.lightBlue[100], 
      
      body: Stack(
        children: [
          if (isPlaying || isGameOver)
            ...obstacles.map((obstacle) {
              return Align(
                alignment: Alignment(obstacle.x, obstacle.y),
                child: Container(
                  width: screenSize.width * obstacle.width,
                  height: screenSize.height * obstacle.height,
                  decoration: BoxDecoration(
                    color: Colors.red[800], 
                    border: Border.all(color: Colors.black, width: 2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              );
            }).toList(),


          Align(
            alignment: Alignment(playerX, playerY),
            child: Transform.rotate(
              angle: playerX * 0.4, 
              child: SizedBox(
                width: screenSize.width * playerWidth,
                height: screenSize.height * playerHeight,
                child: FittedBox(
                  child: Icon(
                    Icons.flight, 
                    color: Colors.blue[900], 
                  ),
                ),
              ),
            ),
          ),

          // Skor (Hanya muncul jika sedang main)
          if (isPlaying || isGameOver)
            Positioned(
              top: 50,
              left: 0,
              right: 0,
              child: Text(
                "$score",
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: Colors.black54,
                ),
              ),
            ),


          if (!isPlaying && !isGameOver)
            Container(
              color: Colors.black.withOpacity(0.4), 
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.flight_takeoff, size: 80, color: Colors.white),
                    const SizedBox(height: 20),
                    const Text(
                      "ExploreNESIA Pilot",
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        shadows: [Shadow(blurRadius: 10, color: Colors.black)],
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      "Miringkan HP untuk menghindari rintangan!",
                      style: TextStyle(color: Colors.white70, fontSize: 16),
                    ),
                    const SizedBox(height: 40),
                    ElevatedButton.icon(
                      onPressed: _startGame,
                      icon: const Icon(Icons.play_arrow),
                      label: const Text("MULAI GAME"),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                        backgroundColor: primaryColor,
                        foregroundColor: Colors.white,
                        textStyle: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class Obstacle {
  double x; double y; double width; double height;
  Obstacle({required this.x, required this.y, required this.width, required this.height});
}