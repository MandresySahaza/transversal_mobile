import 'package:flutter/material.dart';
import 'dart:async';
import 'login_screen.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  String displayedText = "";
  int currentIndex = 0;
  bool showCursor = true;
  final String fullText = "RoadWatchMada";
  Timer? textAnimationTimer;
  Timer? cursorTimer;

  @override
  void initState() {
    super.initState();
    startTextAnimation();
    cursorTimer = Timer.periodic(const Duration(milliseconds: 500), (timer) {
      setState(() {
        showCursor = !showCursor;
      });
    });
  }

  void startTextAnimation() {
    textAnimationTimer = Timer.periodic(const Duration(milliseconds: 150), (timer) {
      if (currentIndex < fullText.length) {
        setState(() {
          displayedText = fullText.substring(0, currentIndex + 1);
          currentIndex++;
        });
      } else {
        timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    textAnimationTimer?.cancel();
    cursorTimer?.cancel();
    super.dispose();
  }

  TextStyle getCharStyle(String char, int position) {
    const defaultStyle = TextStyle(
      fontSize: 38,
      fontWeight: FontWeight.bold,
      color: Colors.black87,
      letterSpacing: 1.5,
    );

    if (char == 'R') {
      return defaultStyle.copyWith(color: Colors.white, backgroundColor: Colors.black87);
    } else if (char == 'W') {
      return defaultStyle.copyWith(color: Colors.red[700]);
    } else if (char == 'M') {
      return defaultStyle.copyWith(color: Colors.green[700]);
    }

    return defaultStyle;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Column(
                children: [
                  Image.asset(
                    'assets/images/logo.png',
                    width: 150,
                    height: 150,
                  ),
                  const SizedBox(height: 30),

                  Center(
                    child: RichText(
                      text: TextSpan(
                        children: <TextSpan>[
                          for (int i = 0; i < displayedText.length; i++)
                            TextSpan(
                              text: displayedText[i],
                              style: getCharStyle(displayedText[i], i),
                            ),
                          TextSpan(
                            text: showCursor ? '_' : ' ',
                            style: const TextStyle(
                              fontSize: 38,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              Column(
                children: [
                  const Text(
                    'Choisissez votre langue / Fidio ny teninao',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Colors.black54,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 30),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      LanguageButton(
                        imagePath: 'assets/images/Mada.png',
                        language: 'Malagasy',
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(builder: (context) => const LoginScreen()),
                          );
                        },
                      ),

                      LanguageButton(
                        imagePath: 'assets/images/France.png',
                        language: 'Français',
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(builder: (context) => const LoginScreen()),
                          );
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class LanguageButton extends StatelessWidget {
  final String imagePath;
  final String language;
  final VoidCallback onTap;

  const LanguageButton({
    super.key,
    required this.imagePath,
    required this.language,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.grey[300]!,
                width: 2,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: Image.asset(imagePath),
            ),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          language,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }
}