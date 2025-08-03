import 'dart:ui'; // wichtig für Blur-Filter (Glassmorphism)
import 'package:flutter/material.dart'; // Grundbaustein für Flutter UI
import 'package:google_fonts/google_fonts.dart'; // für custom Textstyles wie Inter & Roboto

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size; // → aktuelle Screen-Größe holen

    return Scaffold(
      body: Stack(
        // → Schichtet die UI-Elemente übereinander (z. B. Bild + Text + Blur)
        children: [
          // 1) Fullscreen-Hintergrund – liegt ganz unten
          Positioned.fill(
            child: Image.asset(
              'assets/hintergründe/bg_startscreen.png',
              fit: BoxFit
                  .cover, // Bild füllt die gesamte Fläche, ohne verzerrt zu werden
            ),
          ),

          // 2) Cupcake – prominent, leicht aus dem Frame geschoben (damit’s größer wirkt)
          Positioned(
            top: size.height * 0.08, // etwas Platz nach oben
            left: -size.width * 0.05, // leicht über den linken Rand hinaus
            right:
                -size.width *
                0.30, // rechts stark überstehend → visuelle Betonung
            child: Image.asset(
              'assets/grafiken/cupcake_chick.png',
              width:
                  size.width *
                  1.42, // viel größer als der Screen → wirkt episch
              height: size.height * 0.714, // ~70% der Höhe
              fit: BoxFit.contain, // Bild bleibt in Proportion
            ),
          ),

          // 3) SNACK-Schriftzug als Bild – liegt über dem Cupcake
          Positioned(
            top: size.height * 0.50, // etwa Mitte des Screens
            left: -size.width * 0.05,
            right: -size.width * 0.05,
            child: Image.asset(
              'assets/details/snack_snack.png',
              width: size.width * 1.20, // etwas größer als normal
              fit: BoxFit.contain,
            ),
          ),

          // 4) Glass-Card mit Text und CTA-Button
          Positioned(
            left: 25,
            bottom: 78,
            width: 340,
            height: 208, // exakt wie im Figma
            child: ClipRRect(
              borderRadius: BorderRadius.circular(
                30,
              ), // runde Ecken wie Card-Design
              child: BackdropFilter(
                filter: ImageFilter.blur(
                  sigmaX: 90,
                  sigmaY: 90,
                ), // starker Blur-Effekt im Hintergrund
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 28,
                  ),
                  decoration: BoxDecoration(
                    color: Colors
                        .transparent, // nur der Blur zählt, kein Hintergrund
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(
                      color: const Color(
                        0x1AFFFFFF,
                      ), // dünner, leicht weißer Rand (10% Weiß)
                      width: 1,
                    ),
                  ),
                  // Inhalt der Glass-Card
                  child: Column(
                    mainAxisSize:
                        MainAxisSize.min, // Column passt sich dem Inhalt an
                    children: [
                      // Überschrift (Fett + Zentrum)
                      Text(
                        'Feeling Snackish Today?',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.inter(
                          fontSize: 23,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 8),

                      // Beschreibungstext (kleiner, weniger dominant)
                      Text(
                        'Explore Angi’s most popular snack selection\nand get instantly happy.',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.roboto(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Colors.white70,
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Order Now Button
                      SizedBox(
                        width: 220,
                        height: 48,
                        child: TextButton(
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero, // kein internes Padding
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                8,
                              ), // leicht abgerundet
                            ),
                          ),
                          // Navigation zu HomeScreen, wenn gedrückt
                          onPressed: () =>
                              Navigator.pushNamed(context, '/home'),
                          child: Ink(
                            // Hintergrundeffekt (Gradient + Shadow)
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [Color(0xFFE970C4), Color(0xFFF69EA3)],
                              ),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: const Color(0x4DFFFFFF), // 30% Weiß
                                width: 1.5,
                              ),
                              boxShadow: const [
                                BoxShadow(
                                  color: Color(0x80EA71C5), // pinker Glow
                                  offset: Offset(0, 30),
                                  blurRadius: 90, // sehr weich
                                ),
                              ],
                            ),
                            // Text im Button
                            child: Center(
                              child: Text(
                                'Order Now',
                                textAlign: TextAlign.center,
                                style: GoogleFonts.roboto(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
