import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SnackDetailModal extends StatefulWidget {
  const SnackDetailModal({super.key});

  @override
  State<SnackDetailModal> createState() => _SnackDetailModalState();
}

class _SnackDetailModalState extends State<SnackDetailModal> {
  String _selectedSize = 'Large';

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.85,
      maxChildSize: 0.95,
      minChildSize: 0.6,
      builder: (context, scrollController) {
        final size = MediaQuery.of(context).size;
        final screenWidth = size.width;

        return Container(
          decoration: const BoxDecoration(
            color: Color(0xFF1C1C1E),
            borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                top: size.height * -0.14,
                left: 0,
                right: 0,
                child: Center(
                  child: Image.asset(
                    'assets/grafiken/cupkake_cat.png',
                    width: screenWidth * 1.9,
                  ),
                ),
              ),

              // 👉 Hier neu eingefügt: Close-Button (X)
              Positioned(
                top: 24,
                right: 24,
                child: GestureDetector(
                  onTap: () {
                    Navigator.of(context).pop();
                  },
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: Colors.white.withAlpha(128),

                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.close,
                      color: Colors.white70,
                      size: 20,
                    ),
                  ),
                ),
              ),

              ListView(
                controller: scrollController,
                padding: EdgeInsets.fromLTRB(24, screenWidth * 0.52, 24, 32),
                children: [
                  _buildGlassCard(context),
                  const SizedBox(height: 24),
                  _buildOptionsRow(),
                  const SizedBox(height: 32),
                  _buildCTAButton(),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildGlassCard(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(28),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0x12000000),
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: const Color(0x1AFFFFFF)),
          ),
          child: Stack(
            children: [
              const Positioned(
                top: 0,
                right: 0,
                child: Row(
                  children: [
                    Icon(
                      Icons.favorite_border,
                      color: Colors.white70,
                      size: 18,
                    ),
                    SizedBox(width: 4),
                    Text('200', style: TextStyle(color: Colors.white70)),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 20),
                  Center(
                    child: Text(
                      'Mogli’s Cup',
                      style: GoogleFonts.inter(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                        shadows: const [
                          Shadow(color: Color(0x40FFFFFF), blurRadius: 10),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Lorem ipsum dolor sit amet consectetur. Non feugiat imperdiet a vel sit at amet. Mi accumsan feugiat magna aliquam feugiat.',
                    style: GoogleFonts.roboto(
                      fontSize: 13,
                      color: Colors.white70,
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  Center(
                    child: RichText(
                      text: TextSpan(
                        style: GoogleFonts.inter(
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                          letterSpacing: 0.5,
                          shadows: const [
                            Shadow(color: Color(0x80FB63B5), blurRadius: 16),
                          ],
                        ),
                        children: [
                          WidgetSpan(
                            alignment: PlaceholderAlignment.middle,
                            child: Image.asset(
                              'assets/geld/a.png',
                              width: 20,
                              height: 20,
                            ),
                          ),
                          const TextSpan(text: ' 8.99'),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Divider(color: Color(0x2EFFFFFF), thickness: 1),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      _buildImageIconColumn(
                        title: 'Ingredients',
                        imagePaths: const [
                          'assets/ingredients/gluten.png',
                          'assets/ingredients/kcal.png',
                          'assets/ingredients/lowfat.png',
                          'assets/ingredients/sugar.png',
                        ],
                      ),
                      _buildReviewStars(4.0),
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

  Widget _buildImageIconColumn({
    required String title,
    required List<String> imagePaths,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: imagePaths
              .map(
                (path) => Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: Image.asset(
                    path,
                    width: 20,
                    height: 20,
                    fit: BoxFit.contain,
                  ),
                ),
              )
              .toList(),
        ),
      ],
    );
  }

  Widget _buildReviewStars(double rating) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          'Reviews',
          style: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ...List.generate(5, (index) {
              if (rating >= index + 1) {
                return const Icon(
                  Icons.star,
                  color: Color.fromARGB(255, 243, 243, 242),
                  size: 16,
                );
              } else if (rating > index && rating < index + 1) {
                return const Icon(
                  Icons.star_half,
                  color: Color.fromARGB(255, 249, 249, 248),
                  size: 16,
                );
              } else {
                return const Icon(
                  Icons.star_border,
                  color: Color.fromARGB(255, 250, 249, 248),
                  size: 16,
                );
              }
            }),
            const SizedBox(width: 6),
            Text(
              rating.toStringAsFixed(1),
              style: GoogleFonts.inter(color: Colors.white70, fontSize: 13),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildOptionsRow() {
    return Row(
      mainAxisAlignment:
          MainAxisAlignment.center, // beide Elemente zentriert ausrichten
      crossAxisAlignment: CrossAxisAlignment.center, // vertikal mittig
      children: [
        _buildSizeSelector(),
        const SizedBox(width: 78), // größerer Abstand wie in Figma sichtbar
        Row(
          children: [
            _roundIconButton(Icons.remove, () {}),
            const SizedBox(width: 12),
            Text(
              '1',
              style: GoogleFonts.inter(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(width: 12),
            _roundIconButton(Icons.add, () {}),
          ],
        ),
      ],
    );
  }

  Widget _buildSizeSelector() {
    final options = ['Small', 'Medium', 'Large'];

    return Container(
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: const Color(0x0DFFFFFF),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0x33FFFFFF)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: options.map((label) {
          final isSelected = _selectedSize == label;

          return InkWell(
            onTap: () => setState(() => _selectedSize = label),
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: isSelected
                    ? const Color(0x4DFFFFFF)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                label,
                style: GoogleFonts.inter(
                  fontSize: 11,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  color: Colors.white,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _roundIconButton(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: const Color(0x1FFFFFFF),
          shape: BoxShape.circle,
          border: Border.all(color: const Color(0x61FFFFFF)),
        ),
        child: Icon(icon, size: 18, color: Colors.white),
      ),
    );
  }

  Widget _buildCTAButton() {
    return Container(
      decoration: BoxDecoration(
        gradient: const RadialGradient(
          center: Alignment.topLeft,
          radius: 2.5,
          colors: [Color(0xFFF69EA3), Color(0xFFE970C4)],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x80EA71C5), // Glow von unten
            offset: Offset(0, 20),
            blurRadius: 80,
          ),
          BoxShadow(
            color: Color(0x59FFFFFF), // leichter weißer Schein oben
            offset: Offset(0, -4),
            blurRadius: 16,
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent, // macht den Gradient sichtbar
          shadowColor: Colors.transparent, // verhindert doppelten Shadow
          padding: const EdgeInsets.symmetric(vertical: 18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/geld/a.png', width: 18, height: 18),
            const SizedBox(width: 6),
            Text(
              'Add to order for 8.99',
              style: GoogleFonts.inter(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Colors.white,
                shadows: const [
                  Shadow(
                    color: Color(0x33FFFFFF),
                    blurRadius: 6,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
