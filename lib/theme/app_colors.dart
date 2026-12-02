import 'package:flutter/material.dart';

/// Colores y degradados centralizados para mantener la identidad visual.
class AppColors {
  static const Color backgroundStart = Color(0xFF0A0D1C);
  static const Color backgroundEnd = Color(0xFF151A35);
  static const Color background = Color(0xFF0D1020);

  static const Color cardTop = Color(0xFF1A1F3D);
  static const Color cardBottom = Color(0xFF12162E);
  static const Color card = Color(0xFF161B33);
  static const Color displayTop = Color(0xFF1B2040);
  static const Color displayBottom = Color(0xFF141831);

  static const Color numberTop = Color(0xFF262C4F);
  static const Color numberBottom = Color(0xFF1A1F3C);
  static const Color secondaryTop = Color(0xFF303657);
  static const Color secondaryBottom = Color(0xFF202642);
  static const Color purpleStart = Color(0xFF8B5CFF);
  static const Color purpleEnd = Color(0xFF6C3BFF);
  static const Color clearStart = Color(0xFFA274FF);
  static const Color equalsStart = Color(0xFF8B5CFF);
  static const Color equalsEnd = Color(0xFFFF4F9A);

  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color expression = Color(0xFFA9B0D6);
  static const Color label = Color(0xFF7B84B0);
  static const Color textSecondary = Color(0xFFD0D4E5);
  static const Color resultTint = Color(0xFFCDB8FF);
  static const Color divider = Color(0x337B84B0);

  // Cambio visual: centraliza los tonos translúcidos de borde, glow y sombra.
  static const Color purpleGlowBackground = Color(0x387C4DFF);
  static const Color pinkGlowBackground = Color(0x38FF4F9A);
  static const Color purpleGlow = Color(0x668B5CFF);
  static const Color pinkGlow = Color(0x73FF4F9A);
  static const Color cardBorder = Color(0x12FFFFFF);
  static const Color displayBorder = Color(0x0FFFFFFF);
  static const Color buttonBorder = Color(0x14FFFFFF);
  static const Color buttonHighlight = Color(0x0AFFFFFF);
  static const Color cardShadow = Color(0x80000000);
  static const Color displayShadow = Color(0x52000000);
  static const Color buttonShadow = Color(0x73000000);
  static const Color innerShadeStart = Color(0x26000000);
  static const Color innerShadeEnd = Color(0x00000000);
  static const Color noGlow = Color(0x00000000);
  static const Color splash = Color(0x408B5CFF);
  static const Color highlight = Color(0x1F8B5CFF);

  // Cambio visual: usa gradientes específicos para el fondo, tarjetas y teclas.
  static const RadialGradient backgroundGradient = RadialGradient(
    center: Alignment(-0.75, -0.8),
    radius: 1.35,
    colors: [backgroundEnd, backgroundStart],
  );
  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [cardTop, cardBottom],
  );
  static const LinearGradient displayGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [displayTop, displayBottom],
  );
  static const LinearGradient numberGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [numberTop, numberBottom],
  );
  static const LinearGradient secondaryGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [secondaryTop, secondaryBottom],
  );
  static const LinearGradient operatorGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [purpleStart, purpleEnd],
  );
  static const LinearGradient clearGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [clearStart, purpleStart],
  );
  static const LinearGradient equalsGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [equalsStart, equalsEnd],
  );
  static const LinearGradient resultGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [textPrimary, resultTint],
  );
  static const LinearGradient innerShadeGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [innerShadeStart, innerShadeEnd],
  );
}

/// Dimensiones compartidas para botones, layout, espaciado y tipografía.
class AppSizes {
  static const double cardMargin = 16;
  static const double cardPadding = 16;
  static const double cardRadius = 32;
  static const double cardMaxWidth = 420;
  static const double displayRadius = 24;
  static const double buttonRadius = 20;
  static const double buttonSpacing = 12;
  static const double gridPadding = 0;
  static const double buttonInnerPadding = 4;
  static const double headerRadius = 12;
  static const double headerControlSize = 40;
  static const double headerIconSize = 19;
  static const double headerIconGap = 8;
  static const double headerBottomSpacing = 12;
  static const double purpleGlowSize = 300;
  static const double purpleGlowTop = -90;
  static const double purpleGlowLeft = -110;
  static const double pinkGlowSize = 340;
  static const double pinkGlowRight = -120;
  static const double pinkGlowBottom = -100;

  static const double displayPadding = 16;
  static const double compactDisplayPadding = 6;
  static const double veryCompactDisplayPadding = 4;
  static const double displayHorizontalPadding = 16;
  static const double compactDisplayHeight = 170;
  static const double veryCompactDisplayHeight = 105;
  static const double labelFontSize = 12;
  static const double compactLabelFontSize = 10;
  static const double veryCompactLabelFontSize = 9;
  static const double labelLetterSpacing = 1.2;
  static const double labelSpacing = 4;
  static const double veryCompactLabelSpacing = 2;
  static const double expressionFontSize = 19;
  static const double compactExpressionFontSize = 15;
  static const double veryCompactExpressionFontSize = 12;
  static const double historyGap = 8;
  static const double historyFontSize = 12;

  static const double resultFontSize = 64;
  static const double minimumResultFontSize = 32;
  static const double minimumCompactResultFontSize = 18;
  static const double compactResultScale = 0.23;
  static const double resultScale = 0.32;
  static const double dividerThickness = 1;
  static const double dividerSpacing = 10;
  static const double veryCompactDividerSpacing = 3;
  static const double resultLabelSpacing = 3;
  static const double resultSlideOffset = 0.12;

  static const double buttonFontSize = 27;
  static const double glowSigma = 60;
  static const double buttonShadowBlur = 14;
  static const double buttonHighlightBlur = 8;
  static const double operatorGlowBlur = 18;
  static const double equalsGlowBlur = 20;
  static const double cardShadowBlur = 50;
  static const double cardShadowOffset = 20;
  static const double displayShadowBlur = 20;
  static const double displayShadowOffset = 6;
  static const double buttonShadowOffset = 6;
  static const double buttonHighlightOffset = 2;
  static const double operatorGlowOffset = 6;
  static const double equalsGlowOffset = 6;
  static const Duration resultAnimationDuration = Duration(milliseconds: 240);
}
