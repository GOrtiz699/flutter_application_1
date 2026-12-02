import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/*
 * StatelessWidget: el display solo presenta los valores que calcula su padre;
 * no modifica ni almacena el estado de la operación.
 * Recibe la expresión y el resultado como cadenas inmutables.
 */
class Display extends StatelessWidget {
  const Display({super.key, required this.expression, required this.result});

  final String expression;
  final String result;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Cambio visual: adapta tipografía y espacios al alto del display para
        // conservar proporciones incluso en pantallas compactas.
        final veryCompact =
            constraints.maxHeight < AppSizes.veryCompactDisplayHeight;
        final compact = constraints.maxHeight < AppSizes.compactDisplayHeight;
        final verticalPadding = veryCompact
            ? AppSizes.veryCompactDisplayPadding
            : compact
            ? AppSizes.compactDisplayPadding
            : AppSizes.displayPadding;
        final labelFontSize = veryCompact
            ? AppSizes.veryCompactLabelFontSize
            : compact
            ? AppSizes.compactLabelFontSize
            : AppSizes.labelFontSize;
        final expressionFontSize = veryCompact
            ? AppSizes.veryCompactExpressionFontSize
            : compact
            ? AppSizes.compactExpressionFontSize
            : AppSizes.expressionFontSize;
        final resultFontSize =
            (constraints.maxHeight *
                    (compact
                        ? AppSizes.compactResultScale
                        : AppSizes.resultScale))
                .clamp(
                  veryCompact
                      ? AppSizes.minimumCompactResultFontSize
                      : AppSizes.minimumResultFontSize,
                  AppSizes.resultFontSize,
                )
                .toDouble();

        return Container(
          width: double.infinity,
          // Cambio visual: usa gradiente, borde fino y sombra para dar relieve
          // al display respecto de la tarjeta principal.
          decoration: BoxDecoration(
            gradient: AppColors.displayGradient,
            borderRadius: BorderRadius.circular(AppSizes.displayRadius),
            border: Border.all(color: AppColors.displayBorder),
            boxShadow: const [
              BoxShadow(
                color: AppColors.displayShadow,
                blurRadius: AppSizes.displayShadowBlur,
                offset: Offset(0, AppSizes.displayShadowOffset),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppSizes.displayRadius),
            // Cambio visual: simula una sombra interior superior con una capa
            // negra translúcida que se desvanece hacia el contenido.
            child: Stack(
              children: [
                Positioned.fill(
                  child: IgnorePointer(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: AppColors.innerShadeGradient,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    AppSizes.displayHorizontalPadding,
                    verticalPadding,
                    AppSizes.displayHorizontalPadding,
                    verticalPadding,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Cambio visual: etiquetas pequeñas con tracking y tono
                      // gris azulado, igual que en el diseño de referencia.
                      Text(
                        'Expression',
                        textAlign: TextAlign.left,
                        style: TextStyle(
                          color: AppColors.label,
                          fontSize: labelFontSize,
                          fontWeight: FontWeight.w400,
                          letterSpacing: AppSizes.labelLetterSpacing,
                        ),
                      ),
                      SizedBox(
                        height: veryCompact
                            ? AppSizes.veryCompactLabelSpacing
                            : AppSizes.labelSpacing,
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              expression.isEmpty ? ' ' : expression,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.left,
                              style: TextStyle(
                                color: AppColors.expression,
                                fontSize: expressionFontSize,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          const SizedBox(width: AppSizes.historyGap),
                          // Cambio visual: History > es una indicación
                          // decorativa alineada al extremo derecho.
                          const Text(
                            'History >',
                            style: TextStyle(
                              color: AppColors.label,
                              fontSize: AppSizes.historyFontSize,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      // Cambio visual: separador sutil entre expresión y
                      // resultado, con márgenes reducidos en alturas pequeñas.
                      Container(
                        height: AppSizes.dividerThickness,
                        margin: EdgeInsets.only(
                          top: veryCompact
                              ? AppSizes.veryCompactDividerSpacing
                              : AppSizes.dividerSpacing,
                          bottom: veryCompact
                              ? AppSizes.veryCompactDividerSpacing
                              : AppSizes.dividerSpacing,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.divider,
                          borderRadius: BorderRadius.circular(
                            AppSizes.dividerThickness,
                          ),
                        ),
                      ),
                      Text(
                        'Result',
                        textAlign: TextAlign.right,
                        style: TextStyle(
                          color: AppColors.label,
                          fontSize: labelFontSize,
                          fontWeight: FontWeight.w400,
                          letterSpacing: AppSizes.labelLetterSpacing,
                        ),
                      ),
                      SizedBox(height: AppSizes.resultLabelSpacing),
                      SizedBox(
                        key: const Key('calculator-result'),
                        width: double.infinity,
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerRight,
                          // Cambio visual: pinta el resultado con ShaderMask
                          // y anima su entrada sin guardar estado en Display.
                          child: AnimatedSwitcher(
                            duration: AppSizes.resultAnimationDuration,
                            switchInCurve: Curves.easeOutCubic,
                            switchOutCurve: Curves.easeInCubic,
                            transitionBuilder: (child, animation) {
                              final slide = animation.drive(
                                Tween<Offset>(
                                  begin: const Offset(
                                    0,
                                    AppSizes.resultSlideOffset,
                                  ),
                                  end: Offset.zero,
                                ),
                              );
                              return FadeTransition(
                                opacity: animation,
                                child: SlideTransition(
                                  position: slide,
                                  child: child,
                                ),
                              );
                            },
                            child: ShaderMask(
                              key: ValueKey<String>(result),
                              blendMode: BlendMode.srcIn,
                              shaderCallback:
                                  AppColors.resultGradient.createShader,
                              child: Text(
                                result,
                                maxLines: 1,
                                style: TextStyle(
                                  color: AppColors.textPrimary,
                                  fontSize: resultFontSize,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
