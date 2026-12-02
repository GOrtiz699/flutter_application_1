import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import 'calculator_button.dart';

/*
 * StatelessWidget: la cuadrícula organiza las teclas y reenvía eventos; no
 * mantiene estado ni modifica por sí misma sus etiquetas.
 * Recibe el callback que CalculatorScreen usa para interpretar cada tecla.
 */
class ButtonGrid extends StatelessWidget {
  const ButtonGrid({super.key, required this.onButtonPressed});

  final ValueChanged<String> onButtonPressed;

  static const List<List<String>> _rows = [
    ['C', '⌫', '±', '÷'],
    ['7', '8', '9', '×'],
    ['4', '5', '6', '−'],
    ['1', '2', '3', '+'],
  ];

  LinearGradient _gradientForLabel(String label) {
    // Cambio visual: asigna el morado al operador y un tono más claro a C.
    if (label == 'C') {
      return AppColors.clearGradient;
    }
    if (label == '=') {
      return AppColors.equalsGradient;
    }
    if (label == '÷' || label == '×' || label == '−' || label == '+') {
      return AppColors.operatorGradient;
    }
    if (label == '⌫' || label == '±') {
      return AppColors.secondaryGradient;
    }
    return AppColors.numberGradient;
  }

  Color _foregroundColor(String label) {
    if (label == '⌫' || label == '±') {
      return AppColors.textSecondary;
    }
    return AppColors.textPrimary;
  }

  Color _glowForLabel(String label) {
    // Cambio visual: agrega glow morado a operadores y rosa al botón igual.
    if (label == '=') {
      return AppColors.pinkGlow;
    }
    if (label == '÷' || label == '×' || label == '−' || label == '+') {
      return AppColors.purpleGlow;
    }
    return AppColors.noGlow;
  }

  Widget _buildButton(String label) {
    return CalculatorButton(
      label: label,
      gradient: _gradientForLabel(label),
      glowColor: _glowForLabel(label),
      foregroundColor: _foregroundColor(label),
      onPressed: () => onButtonPressed(label),
    );
  }

  Widget _buildRow(List<String> labels) {
    return Row(
      children: [
        for (var index = 0; index < labels.length; index++) ...[
          if (index > 0) const SizedBox(width: AppSizes.buttonSpacing),
          Expanded(child: _buildButton(labels[index])),
        ],
      ],
    );
  }

  Widget _buildBottomRow() {
    // Cambio visual: el cero usa dos fracciones de ancho y el igual queda
    // grande y destacado al final de la última fila.
    return Row(
      children: [
        Expanded(flex: 2, child: _buildButton('0')),
        const SizedBox(width: AppSizes.buttonSpacing),
        Expanded(child: _buildButton('.')),
        const SizedBox(width: AppSizes.buttonSpacing),
        Expanded(child: _buildButton('=')),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    // Cambio visual: cinco filas flexibles llenan el teclado sin dejar espacio
    // inferior vacío y mantienen teclas casi cuadradas en vertical.
    return Padding(
      padding: const EdgeInsets.all(AppSizes.gridPadding),
      child: Column(
        children: [
          for (final row in _rows) ...[
            Expanded(child: _buildRow(row)),
            const SizedBox(height: AppSizes.buttonSpacing),
          ],
          Expanded(child: _buildBottomRow()),
        ],
      ),
    );
  }
}
