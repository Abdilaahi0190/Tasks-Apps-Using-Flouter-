import 'package:flutter/material.dart';
import 'dart:math';

class SomaliQuotesApp extends StatefulWidget {
  const SomaliQuotesApp({super.key});

  @override
  State<SomaliQuotesApp> createState() => _SomaliQuotesAppState();
}

class _SomaliQuotesAppState extends State<SomaliQuotesApp> {
  final List<Map<String, String>> maahmaahyo = [
    {
      "quote": "Nin aan talin jirin talo ma gasho.",
      "meaning": "Qof aan caqli iyo go'aan lahayn, ma maamuli karo arrin.",
    },
    {
      "quote": "Rag waa hadal iyo hawl.",
      "meaning":
          "Ragga runta ahi waxay ku caan yihiin ficil iyo oraah wanaagsan.",
    },
    {
      "quote": "Geed walba midho ma dhasho.",
      "meaning": "Qof walba ma guuleysto; dadaal iyo nasiib ayaa kala saara.",
    },
  ];

  int currentIndex = 0;
  bool isDarkMode = false;

  void showNextQuote() {
    setState(() {
      currentIndex = Random().nextInt(maahmaahyo.length);
    });
  }

  void toggleTheme() {
    setState(() {
      isDarkMode = !isDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    final quote = maahmaahyo[currentIndex];

    final bgGradient = isDarkMode
        ? const LinearGradient(
            colors: [Color(0xFF1E1E2C), Color(0xFF23233A)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          )
        : const LinearGradient(
            colors: [Color(0xFFEDE7F6), Color(0xFFD1C4E9)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          );

    final textColor = isDarkMode ? Colors.white : Colors.black87;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Somali Quotes",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: isDarkMode
            ? const Color(0xFF6A1B9A)
            : Colors.deepPurple,
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert), // ✅ three vertical dots
            color: isDarkMode ? const Color(0xFF2E2E40) : Colors.white,
            onSelected: (value) {
              if (value == 'theme') toggleTheme();
            },
            itemBuilder: (context) => [
              PopupMenuItem<String>(
                value: 'theme',
                child: Row(
                  children: [
                    Icon(
                      isDarkMode ? Icons.light_mode : Icons.dark_mode,
                      color: isDarkMode ? Colors.yellow : Colors.deepPurple,
                    ),
                    const SizedBox(width: 10),
                    Text(
                      isDarkMode
                          ? "Switch to Light Mode"
                          : "Switch to Dark Mode",
                      style: TextStyle(
                        color: isDarkMode
                            ? Colors.white
                            : Colors.deepPurpleAccent,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 600),
        decoration: BoxDecoration(gradient: bgGradient),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 500),
                  transitionBuilder: (child, animation) =>
                      FadeTransition(opacity: animation, child: child),
                  child: Text(
                    quote["quote"]!,
                    key: ValueKey(currentIndex),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      fontStyle: FontStyle.italic,
                      color: textColor,
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                Text(
                  quote["meaning"]!,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: isDarkMode ? Colors.grey[300] : Colors.black54,
                  ),
                ),
                const SizedBox(height: 40),
                ElevatedButton(
                  onPressed: showNextQuote,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isDarkMode
                        ? Colors.deepPurpleAccent
                        : Colors.deepPurple,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 40,
                      vertical: 15,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    elevation: 8,
                  ),
                  child: Text(
                    "Show Another",
                    style: TextStyle(
                      color: Colors.white, // ✅ clearer text
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.8,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
