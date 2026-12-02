import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../widgets/button_grid.dart';
import '../widgets/display.dart';

/*
 * StatefulWidget: las pulsaciones cambian la operación y el resultado, por lo
 * que la pantalla necesita actualizarse mediante setState.
 * El estado asociado maneja la entrada actual, la expresión, el resultado,
 * el operador pendiente y el primer operando.
 */
class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

/*
 * Estado de CalculatorScreen: conserva los valores que cambian durante los
 * cálculos y notifica a Flutter para volver a dibujar el display.
 */
class _CalculatorScreenState extends State<CalculatorScreen> {
  String _currentInput = '0';
  String _expression = '';
  String _result = '0';
  String? _operator;
  double? _firstOperand;
  bool _startNewInput = false;

  static const Map<String, String> _operators = {
    '÷': '÷',
    '×': '×',
    '−': '−',
    '+': '+',
  };

  void _onButtonPressed(String label) {
    if (_operators.containsKey(label)) {
      _setOperator(label);
    } else if (label == '=') {
      _calculate();
    } else if (label == 'C') {
      _clear();
    } else if (label == '⌫') {
      _deleteLastDigit();
    } else if (label == '.') {
      _addDecimalPoint();
    } else if (label == '±') {
      _toggleSign();
    } else {
      _addDigit(label);
    }
  }

  void _addDigit(String digit) {
    setState(() {
      if (_startNewInput) {
        _currentInput = digit;
        _startNewInput = false;
        if (_operator == null) {
          _expression = '';
        }
      } else if (_currentInput == '0') {
        _currentInput = digit;
      } else if (_currentInput == '-0') {
        _currentInput = '-$digit';
      } else {
        _currentInput += digit;
      }

      _result = _currentInput;
      _updatePendingExpression();
    });
  }

  void _addDecimalPoint() {
    setState(() {
      if (_startNewInput) {
        _currentInput = '0.';
        _startNewInput = false;
        if (_operator == null) {
          _expression = '';
        }
      } else if (!_currentInput.contains('.')) {
        _currentInput += '.';
      }

      _result = _currentInput;
      _updatePendingExpression();
    });
  }

  void _toggleSign() {
    setState(() {
      if (_startNewInput) {
        _currentInput = '0';
        _startNewInput = false;
      }
      _currentInput = _currentInput.startsWith('-')
          ? _currentInput.substring(1)
          : '-$_currentInput';
      _result = _currentInput;
      _updatePendingExpression();
    });
  }

  void _setOperator(String operator) {
    setState(() {
      if (_operator != null && !_startNewInput) {
        final secondOperand = double.tryParse(_currentInput);
        if (secondOperand == null) {
          _showError();
          return;
        }
        final intermediate = _performCalculation(
          _firstOperand!,
          secondOperand,
          _operator!,
        );
        if (intermediate == null) {
          _showError();
          return;
        }
        _firstOperand = intermediate;
        _currentInput = _formatNumber(intermediate);
        _result = _currentInput;
      } else {
        _firstOperand = double.tryParse(_currentInput);
      }

      _operator = operator;
      _startNewInput = true;
      _expression = '${_formatNumber(_firstOperand!)} $operator';
    });
  }

  void _calculate() {
    if (_operator == null || _firstOperand == null || _startNewInput) {
      return;
    }

    setState(() {
      final secondOperand = double.tryParse(_currentInput);
      if (secondOperand == null) {
        _showError();
        return;
      }

      final first = _firstOperand!;
      final operator = _operator!;
      final answer = _performCalculation(first, secondOperand, operator);
      if (answer == null) {
        _showError();
        return;
      }

      _expression =
          '${_formatNumber(first)} $operator ${_formatNumber(secondOperand)} =';
      _result = _formatNumber(answer);
      _currentInput = _result;
      _operator = null;
      _firstOperand = null;
      _startNewInput = true;
    });
  }

  double? _performCalculation(double first, double second, String operator) {
    switch (operator) {
      case '+':
        return first + second;
      case '−':
        return first - second;
      case '×':
        return first * second;
      case '÷':
        if (second == 0) {
          return null;
        }
        return first / second;
      default:
        return null;
    }
  }

  void _showError() {
    _expression = 'Error en la operación';
    _result = 'Error';
    _currentInput = '0';
    _operator = null;
    _firstOperand = null;
    _startNewInput = true;
  }

  void _updatePendingExpression() {
    if (_operator != null && _firstOperand != null) {
      _expression =
          '${_formatNumber(_firstOperand!)} $_operator $_currentInput';
    }
  }

  void _deleteLastDigit() {
    setState(() {
      if (_startNewInput) {
        _currentInput = '0';
        _startNewInput = false;
        if (_operator == null) {
          _expression = '';
        }
      } else if (_currentInput.length <= 1 ||
          (_currentInput.length == 2 && _currentInput.startsWith('-'))) {
        _currentInput = '0';
      } else {
        _currentInput = _currentInput.substring(0, _currentInput.length - 1);
        if (_currentInput == '-') {
          _currentInput = '0';
        }
      }
      _result = _currentInput;
      _updatePendingExpression();
    });
  }

  void _clear() {
    setState(() {
      _currentInput = '0';
      _expression = '';
      _result = '0';
      _operator = null;
      _firstOperand = null;
      _startNewInput = false;
    });
  }

  String _formatNumber(double value) {
    if (!value.isFinite) {
      return 'Error';
    }
    if (value == 0) {
      return '0';
    }
    if (value == value.roundToDouble()) {
      return value.toStringAsFixed(0);
    }
    if (value.abs() >= 1e15 || value.abs() < 1e-8) {
      final parts = value.toStringAsExponential(6).split('e');
      final mantissa = parts.first
          .replaceFirst(RegExp(r'0+$'), '')
          .replaceFirst(RegExp(r'\.$'), '');
      return '${mantissa}e${parts.last}';
    }

    final fixed = value.toStringAsFixed(10);
    return fixed
        .replaceFirst(RegExp(r'0+$'), '')
        .replaceFirst(RegExp(r'\.$'), '');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      // Cambio visual: el fondo radial y los círculos difuminados crean
      // profundidad detrás de la tarjeta sin alterar los controles.
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: SafeArea(
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                top: AppSizes.purpleGlowTop,
                left: AppSizes.purpleGlowLeft,
                child: ImageFiltered(
                  imageFilter: ImageFilter.blur(
                    sigmaX: AppSizes.glowSigma,
                    sigmaY: AppSizes.glowSigma,
                  ),
                  child: Container(
                    width: AppSizes.purpleGlowSize,
                    height: AppSizes.purpleGlowSize,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.purpleGlowBackground,
                    ),
                  ),
                ),
              ),
              Positioned(
                right: AppSizes.pinkGlowRight,
                bottom: AppSizes.pinkGlowBottom,
                child: ImageFiltered(
                  imageFilter: ImageFilter.blur(
                    sigmaX: AppSizes.glowSigma,
                    sigmaY: AppSizes.glowSigma,
                  ),
                  child: Container(
                    width: AppSizes.pinkGlowSize,
                    height: AppSizes.pinkGlowSize,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.pinkGlowBackground,
                    ),
                  ),
                ),
              ),
              Center(
                // Cambio visual: limita y centra la tarjeta en pantallas
                // anchas para conservar una proporción elegante.
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: AppSizes.cardMaxWidth,
                  ),
                  child: Container(
                    width: double.infinity,
                    margin: const EdgeInsets.all(AppSizes.cardMargin),
                    padding: const EdgeInsets.all(AppSizes.cardPadding),
                    // Cambio visual: tarjeta degradada con borde fino y sombra
                    // amplia para elevarla visualmente sobre el fondo.
                    decoration: BoxDecoration(
                      gradient: AppColors.cardGradient,
                      borderRadius: BorderRadius.circular(AppSizes.cardRadius),
                      border: Border.all(color: AppColors.cardBorder),
                      boxShadow: const [
                        BoxShadow(
                          color: AppColors.cardShadow,
                          blurRadius: AppSizes.cardShadowBlur,
                          offset: Offset(0, AppSizes.cardShadowOffset),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        // Cambio visual: cabecera decorativa con controles
                        // de 40x40, sin acciones ni cambios de estado.
                        Padding(
                          padding: const EdgeInsets.fromLTRB(
                            0,
                            0,
                            0,
                            AppSizes.headerBottomSpacing,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _buildHeaderIcon(Icons.menu_rounded),
                              Row(
                                children: [
                                  _buildHeaderIcon(Icons.wb_sunny_rounded),
                                  const SizedBox(width: AppSizes.headerIconGap),
                                  _buildHeaderIcon(Icons.nightlight_round),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Display(
                            expression: _expression,
                            result: _result,
                          ),
                        ),
                        Expanded(
                          flex: 5,
                          child: ButtonGrid(onButtonPressed: _onButtonPressed),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Cambio visual: cada icono decorativo usa el degradado de las teclas
  // numéricas, borde sutil y dimensiones idénticas.
  Widget _buildHeaderIcon(IconData icon) {
    return Container(
      width: AppSizes.headerControlSize,
      height: AppSizes.headerControlSize,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        gradient: AppColors.numberGradient,
        borderRadius: BorderRadius.circular(AppSizes.headerRadius),
        border: Border.all(color: AppColors.buttonBorder),
      ),
      child: Icon(
        icon,
        color: AppColors.textSecondary,
        size: AppSizes.headerIconSize,
      ),
    );
  }
}

/*
 * JUSTIFICACIÓN DEL LAYOUT
 * Scaffold ofrece la estructura de la pantalla y SafeArea evita que el
 * contenido quede bajo las barras del sistema. Column coloca la cabecera,
 * el display y el teclado en vertical. Expanded reparte el espacio principal
 * en proporción 2:5. ButtonGrid organiza las cinco filas con Row y Expanded,
 * de modo que las teclas ocupan toda la zona disponible y el cero puede abarcar
 * dos columnas sin dejar espacio muerto bajo el teclado.
 */
