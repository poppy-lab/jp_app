import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'detail_modal.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key}); // Standard-Konstruktor

  // Methode zum Erzeugen eines Kategorie-Chips
  Widget _buildCategoryChip(
    String label, // Beschriftung des Chips
    bool selected, { // Markierungszustand
    bool withIcon = false, // Optional: Symbol anzeigen?
  }) {
    return Padding(
      padding: const EdgeInsets.only(right: 8), // Abstand nach rechts
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 8,
        ), // Innenabstand
        decoration: BoxDecoration(
          color: selected
              ? const Color(0x4DFFFFFF)
              : const Color(
                  0x26FFFFFF,
                ), // Hintergrund halbtransparent je nach Auswahl
          borderRadius: BorderRadius.circular(20), // Abgerundete Ecken
          border: Border.all(
            color: selected
                ? const Color(0x80FFFFFF)
                : const Color(0x4DFFFFFF), // Rahmenfarbe an Auswahl angepasst
            width: 1, // Rahmendicke
          ),
        ),
        child: Row(
          children: [
            if (withIcon) ...[
              // Wenn Icon gewünscht
              const Icon(
                Icons.grid_view,
                size: 16,
                color: Colors.white70,
              ), // Raster-Icon für "Alle Kategorien"
              const SizedBox(width: 4), // Abstand zwischen Icon und Text
            ],
            Text(
              label, // Chip-Text
              style: GoogleFonts.inter(
                fontSize: 15, // Textgröße
                fontWeight: FontWeight.w500, // Schriftgewicht
                color: Colors.white, // Textfarbe
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Methode zum Erzeugen eines Buttons im Figma-Stil
  Widget _buildFigmaStyleButton(BuildContext context) {
    return Container(
      width: 85, // Feste Breite
      height: 40, // Feste Höhe
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14), // Leicht abgerundete Ecken
        gradient: const RadialGradient(
          center: Alignment(-0.5, -0.5), // Gradientenzentrum leicht versetzt
          radius: 1.6, // Ausdehnung des Farbverlaufs
          colors: [Color(0xFF908CF5), Color(0xFFBB8DE1)], // Violet-Pink-Verlauf
        ),
        boxShadow: const [
          // Mehrschichtiger Schatten für Tiefe
          BoxShadow(
            color: Color(0x809375B6),
            blurRadius: 10,
            offset: Offset(0, -3),
          ),
          BoxShadow(color: Color(0x80FFACE4), blurRadius: 15),
          BoxShadow(
            color: Color(0x80EA71C5),
            blurRadius: 90,
            offset: Offset(0, 30),
          ),
        ],
      ),
      child: TextButton(
        style: TextButton.styleFrom(
          padding: EdgeInsets.zero, // Kein extra Innenabstand
          tapTargetSize: MaterialTapTargetSize.shrinkWrap, // Button passt genau
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ), // Eckenradius
        ),
        onPressed: () => showModalBottomSheet(
          context: context, // Kontext für das Modal
          isScrollControlled: true, // Volle Bildschirmhöhe erlaubt
          backgroundColor: Colors.transparent, // Transparenter Hintergrund
          builder: (_) => const SnackDetailModal(), // Eigenes Modal mit Details
        ),
        child: Text(
          'Add to order', // Button-Text
          style: GoogleFonts.inter(
            fontSize: 10, // Kleine Schrift
            fontWeight: FontWeight.w700, // Fett
            color: Colors.white, // Weißer Text
          ),
        ),
      ),
    );
  }

  // Methode zum Erzeugen einer Empfehlungs-Karte
  Widget _buildRecommendCard({
    required BuildContext context, // Kontext für Navigation/Modals
    required String assetImage, // Bildpfad für das Produktbild
    required String title, // Titel des Produkts
    required String subtitle, // Untertitel / Beschreibung
    required String price, // Preisangabe
    required int likes, // Anzahl Likes (wird aktuell nicht dynamisch genutzt)
  }) {
    return GestureDetector(
      onTap: () => showModalBottomSheet(
        context: context, // Kontext für das Modal
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (_) => const SnackDetailModal(), // Öffnet Detail-Modal
      ),
      child: Container(
        width: 200, // Feste Breite pro Karte
        margin: const EdgeInsets.only(right: 16), // Abstand zur nächsten Karte
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24), // Runde Ecken
          gradient: const LinearGradient(
            colors: [
              Color.fromARGB(0, 255, 255, 255), // Transparenter Anteil
              Color.fromARGB(189, 144, 140, 245), // Lila Tönung
              Color.fromARGB(189, 140, 91, 234), // Etwas dunkleres Lila
            ],
            stops: [0.07, 0.61, 1.0], // Farbpositionen im Verlauf
            begin: Alignment.topLeft, // Verlauf startet oben links
            end: Alignment.bottomRight, // Verlauf endet unten rechts
          ),
          border: Border.all(
            color: const Color(0x80FFFFFF),
            width: 1.5,
          ), // Weißer Rahmen
        ),
        child: SizedBox(
          height: 200, // Feste Höhe
          child: Padding(
            padding: const EdgeInsets.all(14), // Innenabstand
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start, // Elemente linksbündig
              children: [
                Center(
                  child: Image.asset(
                    assetImage, // Produktbild
                    width: 150, // Bildbreite
                    height: 150, // Bildhöhe
                    fit: BoxFit.contain, // Bild vollständig anzeigen
                  ),
                ),
                const SizedBox(height: 2), // Kleiner Abstand
                Text(
                  title, // Produktname
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                Text(
                  subtitle, // Beschreibung
                  style: GoogleFonts.roboto(
                    fontSize: 10,
                    color: Colors.white70, // Leicht transparenter Text
                  ),
                ),
                const SizedBox(height: 12), // Abstand vor Preis-Leiste
                Row(
                  children: [
                    Text(
                      price, // Preisangabe
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    const Spacer(), // Schiebt den Like-Container an den rechten Rand
                    Container(
                      padding: const EdgeInsets.all(
                        6,
                      ), // Innenabstand fürs Icon
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle, // Kreisförmig
                        color: Colors.white24, // Weiß mit 24% Deckkraft
                      ),
                      child: const Icon(
                        Icons.favorite_border, // Herz-Symbol für Likes
                        size: 16,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 4), // Kleiner Abstand
                    const Text(
                      '200', // Statische Like-Anzahl (Platzhalter)
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                  ],
                ),
                const SizedBox(height: 0), // Platzhalter für weitere Abstände
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/hintergründe/bg_mainscreen.png', // Hintergrundbild
              fit: BoxFit.cover, // Bild füllt den gesamten Bereich
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(
                bottom: 48,
              ), // Platz für BottomButtons
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start, // Inhalte linksbündig
                children: [
                  const SizedBox(height: 20), // Abstand oben
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                    ), // Rand seitlich
                    child: Text(
                      'Choose Your  Favorite\nSnack', // Überschrift mit Zeilenumbruch
                      style: GoogleFonts.inter(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12), // Abstand
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal, // Horizontales Scrollen
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      children: [
                        _buildCategoryChip(
                          'All categories',
                          false,
                          withIcon: true, // Chip mit Icon
                        ),
                        _buildCategoryChip('Salty', true), // Ausgewählt
                        _buildCategoryChip('Sweet', false),
                        _buildCategoryChip('Dairy', false),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24), // Abstand vor Hero-Section
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Stack(
                      clipBehavior: Clip.none, // Überstehenden Inhalt anzeigen
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(28),
                          child: BackdropFilter(
                            filter: ImageFilter.blur(
                              sigmaX: 18,
                              sigmaY: 18,
                            ), // Unscharfer Hintergrund
                            child: const SizedBox(
                              width: double.infinity,
                              height: 200,
                            ),
                          ),
                        ),
                        Image.asset(
                          'assets/details/cut_card.png', // Dekoratives Bild
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                        Positioned(
                          top: 20,
                          left: 20,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    'Angi’s Yummy Burger', // Titel des Snacks
                                    style: GoogleFonts.inter(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  const Icon(
                                    Icons.star, // Bewertungs-Stern
                                    size: 14,
                                    color: Colors.amber,
                                  ),
                                  const SizedBox(width: 4),
                                  const Text(
                                    '4.8', // Bewertungs-Wert
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 14, // Schriftgröße
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4), // Abstand unter Titel
                              Text(
                                'Delish vegan burger\nthat tastes like heaven', // Beschreibung mit Zeilenumbruch
                                style: GoogleFonts.roboto(
                                  fontSize: 13,
                                  color: Colors.white70,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'A 13.99', // Preisangabe
                                style: GoogleFonts.inter(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Positioned(
                          right: -15,
                          bottom: -10,
                          child: Transform.scale(
                            scale: 1.45, // Vergrößerung des Bildes
                            alignment: Alignment.bottomRight,
                            child: Image.asset(
                              'assets/grafiken/burger.png', // Burger-Grafik
                              width: 160,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 50,
                          left: 20,
                          child: _buildFigmaStyleButton(
                            context,
                          ), // Call-to-Action Button
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 28),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      'We Recommend', // Abschnittsüberschrift
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 265, // Höhe der Empfehlungsliste
                    child: ListView(
                      scrollDirection: Axis.horizontal, // Horizontal scrollbar
                      padding: const EdgeInsets.only(left: 16, right: 8),
                      children: [
                        _buildRecommendCard(
                          context: context,
                          assetImage: 'assets/grafiken/cupkake_cat.png',
                          title: 'Mogli’s Cup',
                          subtitle: 'Strawberry ice cream',
                          price: 'A 8.99',
                          likes: 200, // Likes>Z.Z. statisch
                        ),
                        _buildRecommendCard(
                          context: context,
                          assetImage: 'assets/grafiken/icecream.png',
                          title: 'Balu’s Cup',
                          subtitle: 'Pistachio ice cream',
                          price: 'A 8.99',
                          likes: 165,
                        ),
                        _buildRecommendCard(
                          context: context,
                          assetImage: 'assets/grafiken/icecream_stick.png',
                          title: 'Smiling David',
                          subtitle: 'Coffee ice cream',
                          price: 'A 3.99',
                          likes: 310,
                        ),
                        _buildRecommendCard(
                          context: context,
                          assetImage: 'assets/grafiken/icecream_cone.png',
                          title: 'Kai in a Cone',
                          subtitle: 'Vanilla ice cream',
                          price: 'A 3.99',
                          likes: 290,
                        ),
                      ],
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
