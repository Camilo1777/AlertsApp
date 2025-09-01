import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sonidos Chistosos',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
      ),
      home: const MyHomePage(title: 'Sonidos Chistosos'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  final String title;
  const MyHomePage({Key? key, required this.title}) : super(key: key);

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final AudioPlayer _audioPlayer = AudioPlayer();

  // Lista de sonidos chistosos comunes (debes agregar los archivos en assets/audio/)
  final List<Map<String, dynamic>> funnySounds = [
    {'label': 'PEDO GRACIOSO', 'file': 'pedo.mp3', 'icon': Icons.air, 'color': Colors.brown},
    {'label': 'RISA LOCA', 'file': 'risa_loca.mp3', 'icon': Icons.mood, 'color': Colors.green},
    {'label': 'GRITO CABRA', 'file': 'grito_cabra.mp3', 'icon': Icons.pets, 'color': Colors.orange},
    {'label': 'RISA DE BEBÉ', 'file': 'risa_bebe.mp3', 'icon': Icons.child_care, 'color': Colors.red},
    
  ];

  void _playSound(String fileName) async {
    await _audioPlayer.stop();
    await _audioPlayer.play(AssetSource('audio/$fileName'));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green.shade600,
        title: Text('😂 Sonidos Chistosos 🎪', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.lime.shade100,
              Colors.yellow.shade50,
              Colors.white,
            ],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                '🤣 ¡Toca y ríete! 🤣',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.green),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),
              ...funnySounds.map((sound) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 20.0),
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(280, 75),
                    textStyle: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    backgroundColor: sound['color'],
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                    elevation: 8,
                    shadowColor: sound['color'].withOpacity(0.5),
                  ),
                  icon: Icon(sound['icon'], size: 32),
                  label: Text(sound['label']!),
                  onPressed: () => _playSound(sound['file']!),
                ),
              )),
              const SizedBox(height: 30),
              Container(
                padding: const EdgeInsets.all(16),
                margin: const EdgeInsets.symmetric(horizontal: 30),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.green.shade300, width: 2),
                ),
                child: const Text(
                  '😜 ¡Diversión garantizada! 😜',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.green),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}