import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:math';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    themeMode: ThemeMode.dark,
    home: BituApp(),
  ));
}

class BituApp extends StatefulWidget {
  const BituApp({super.key});

  @override
  State<BituApp> createState() => _BituAppState();
}

class _BituAppState extends State<BituApp> {
  bool _mostrandoSplash = true;

  @override
  Widget build(BuildContext context) {
    return _mostrandoSplash 
        ? BituSplash(aoFinalizar: () => setState(() => _mostrandoSplash = false))
        : const BituHome();
  }
}

// --- EFEITO DE MISTURA E EXPLOSÃO ---
class BituSplash extends StatefulWidget {
  final VoidCallback aoFinalizar;
  const BituSplash({super.key, required this.aoFinalizar});

  @override
  State<BituSplash> createState() => _BituSplashState();
}

class _BituSplashState extends State<BituSplash> {
  @override
  void initState() {
    super.initState();
    // Splash de 4 segundos usando a imagem personalizada
    Timer(const Duration(seconds: 4), () {
      if (mounted) {
        widget.aoFinalizar();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Image.asset(
          'assets/splash.png',
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}

// --- TELA PRINCIPAL (BITU.COM) ---
class BituHome extends StatefulWidget {
  const BituHome({super.key});

  @override
  State<BituHome> createState() => _BituHomeState();
}

class _BituHomeState extends State<BituHome> {
  int _abaSelecionada = 0;

  final List<String> _titulos = ["PLAYSTATION", "XBOX", "NINTENDO", "ROCKSTAR", "BUSCA"];

  // Dados dos jogos por categoria
  final Map<String, List<Map<String, String>>> _jogos = {
    "ROCKSTAR": [
      {"nome": "GTA VI (Oficial Stream)", "dev": "Rockstar Games • 10TB"},
      {"nome": "Red Dead Redemption 2", "dev": "Rockstar Games • 10TB"},
      {"nome": "Bully: Scholarship Ed.", "dev": "Rockstar Games • 10TB"},
    ],
    "PLAYSTATION": [
      {"nome": "God of War Ragnarök", "dev": "Sony Santa Monica • 10TB"},
      {"nome": "The Last of Us Part II", "dev": "Naughty Dog • 10TB"},
      {"nome": "Spider-Man 2", "dev": "Insomniac Games • 10TB"},
    ],
    "XBOX": [
      {"nome": "Halo Infinite", "dev": "343 Industries • 10TB"},
      {"nome": "Forza Horizon 5", "dev": "Playground Games • 10TB"},
      {"nome": "Gears 5", "dev": "The Coalition • 10TB"},
    ],
    "NINTENDO": [
      {"nome": "Zelda: Tears of the Kingdom", "dev": "Nintendo EPD • 10TB"},
      {"nome": "Super Mario Odyssey", "dev": "Nintendo • 10TB"},
      {"nome": "Mario Kart 8 Deluxe", "dev": "Nintendo • 10TB"},
    ],
  };

  Widget _buildCatalogo(String categoria) {
    List<Map<String, String>> jogos = _jogos[categoria] ?? [];

    return ListView.builder(
      itemCount: jogos.length,
      itemBuilder: (context, index) {
        return Card(
          color: Colors.grey[900],
          margin: const EdgeInsets.all(8),
          child: ListTile(
            leading: const Icon(Icons.cloud_download, color: Colors.yellow),
            title: Text(jogos[index]["nome"]!, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
            subtitle: Text(jogos[index]["dev"]!, style: const TextStyle(color: Colors.cyan)),
            trailing: const Icon(Icons.play_circle_fill, color: Colors.white),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text("bitu.com", style: TextStyle(color: Colors.yellow, fontWeight: FontWeight.bold)),
        actions: const [Center(child: Padding(padding: EdgeInsets.all(10), child: Text("10 TB", style: TextStyle(color: Colors.yellow))))],
      ),
      body: _abaSelecionada == 4 
          ? _telaBusca() 
          : _buildCatalogo(_titulos[_abaSelecionada]),
      
      // ABAS NA PARTE DE BAIXO
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _abaSelecionada,
        onTap: (index) => setState(() => _abaSelecionada = index),
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.black,
        selectedItemColor: Colors.yellow,
        unselectedItemColor: Colors.white38,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.sports_esports), label: 'PS'),
          BottomNavigationBarItem(icon: Icon(Icons.videogame_asset), label: 'XBOX'),
          BottomNavigationBarItem(icon: Icon(Icons.switch_left), label: 'NS'),
          BottomNavigationBarItem(icon: Icon(Icons.star), label: 'R'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'LUPA'),
        ],
      ),
    );
  }

  Widget _telaBusca() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          TextField(
            style: const TextStyle(color: Colors.black),
            decoration: InputDecoration(
              hintText: "Pesquisar na biblioteca imensa...",
              hintStyle: const TextStyle(color: Colors.grey),
              fillColor: Colors.white,
              filled: true,
              prefixIcon: const Icon(Icons.search, color: Colors.grey),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            ),
          ),
          const SizedBox(height: 20),
          const Expanded(
            child: Center(
              child: Text("Digite o nome de um jogo para buscar...", style: TextStyle(color: Colors.white54)),
            ),
          ),
        ],
      ),
    );
  }
}
