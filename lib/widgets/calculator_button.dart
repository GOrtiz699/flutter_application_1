import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/app_colors.dart';

/*
 * StatelessWidget: una tecla es una vista reutilizable y no mantiene estado;
 * comunica cada pulsación al padre mediante onPressed.
 * Recibe su etiqueta, colores y callback como datos inmutables.
 */
class CalculatorButton extends StatelessWidget {
  const CalculatorButton({
    super.key,
    required this.label,
    required this.gradient,
    required this.glowColor,
    required this.foregroundColor,
    required this.onPressed,
  });

  final String label;
  final LinearGradient gradient;
  final Color glowColor;
  final Color foregroundColor;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSizes.buttonInnerPadding),
      alignment: Alignment.center,
      // Cambio visual: usa degradado, radio menor y sombra para un relieve
      // neumórfico con borde luminoso y resplandor de color en teclas clave.
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(AppSizes.buttonRadius),
        border: Border.all(color: AppColors.buttonBorder),
        boxShadow: [
          BoxShadow(
            color: AppColors.buttonShadow,
            blurRadius: AppSizes.buttonShadowBlur,
            offset: const Offset(0, AppSizes.buttonShadowOffset),
          ),
          const BoxShadow(
            color: AppColors.buttonHighlight,
            blurRadius: AppSizes.buttonHighlightBlur,
            offset: Offset(0, -AppSizes.buttonHighlightOffset),
          ),
          if (glowColor != AppColors.noGlow)
            BoxShadow(
              color: glowColor,
              blurRadius: label == '='
                  ? AppSizes.equalsGlowBlur
                  : AppSizes.operatorGlowBlur,
              offset: Offset(
                0,
                label == '='
                    ? AppSizes.equalsGlowOffset
                    : AppSizes.operatorGlowOffset,
              ),
            ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          // Cambio visual: refuerza el feedback con splash y highlight morados,
          // y un radio que coincide exactamente con el borde de la tecla.
          splashColor: AppColors.splash,
          highlightColor: AppColors.highlight,
          borderRadius: BorderRadius.circular(AppSizes.buttonRadius),
          onTap: () {
            // Cambio visual de interacción: da una respuesta háptica ligera.
            HapticFeedback.lightImpact();
            onPressed();
          },
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                color: foregroundColor,
                fontSize: AppSizes.buttonFontSize,
                fontWeight: int.tryParse(label) != null || label == '.'
                    ? FontWeight.w500
                    : FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
