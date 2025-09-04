import 'package:flutter/material.dart';

class AppAnimations {
  // Durações
  static const Duration durationFast = Duration(milliseconds: 150);
  static const Duration durationNormal = Duration(milliseconds: 300);
  static const Duration durationSlow = Duration(milliseconds: 500);

  // Curvas
  static const Curve curveDefault = Curves.easeInOut;
  static const Curve curveFast = Curves.easeIn;
  static const Curve curveSlow = Curves.easeOut;
  static const Curve curveBounce = Curves.bounceOut;
  static const Curve curveElastic = Curves.elasticOut;

  // Animações de entrada
  static const Duration fadeInDuration = Duration(milliseconds: 300);
  static const Duration slideInDuration = Duration(milliseconds: 300);
  static const Duration scaleInDuration = Duration(milliseconds: 300);
  static const Duration rotateInDuration = Duration(milliseconds: 300);

  // Animações de saída
  static const Duration fadeOutDuration = Duration(milliseconds: 300);
  static const Duration slideOutDuration = Duration(milliseconds: 300);
  static const Duration scaleOutDuration = Duration(milliseconds: 300);
  static const Duration rotateOutDuration = Duration(milliseconds: 300);

  // Animações de transição
  static const Duration pageTransitionDuration = Duration(milliseconds: 300);
  static const Duration dialogTransitionDuration = Duration(milliseconds: 300);
  static const Duration bottomSheetTransitionDuration = Duration(milliseconds: 300);

  // Animações de feedback
  static const Duration rippleDuration = Duration(milliseconds: 300);
  static const Duration splashDuration = Duration(milliseconds: 300);
  static const Duration highlightDuration = Duration(milliseconds: 300);

  // Animações de carregamento
  static const Duration loadingDuration = Duration(milliseconds: 1500);
  static const Duration shimmerDuration = Duration(milliseconds: 1500);
  static const Duration progressDuration = Duration(milliseconds: 1500);

  // Animações de notificação
  static const Duration notificationDuration = Duration(milliseconds: 300);
  static const Duration snackbarDuration = Duration(milliseconds: 300);
  static const Duration toastDuration = Duration(milliseconds: 300);

  // Animações de menu
  static const Duration menuDuration = Duration(milliseconds: 300);
  static const Duration dropdownDuration = Duration(milliseconds: 300);
  static const Duration popupDuration = Duration(milliseconds: 300);

  // Animações de scroll
  static const Duration scrollDuration = Duration(milliseconds: 300);
  static const Duration scrollToTopDuration = Duration(milliseconds: 300);
  static const Duration scrollToBottomDuration = Duration(milliseconds: 300);

  // Animações de gestos
  static const Duration dragDuration = Duration(milliseconds: 300);
  static const Duration swipeDuration = Duration(milliseconds: 300);
  static const Duration pinchDuration = Duration(milliseconds: 300);

  // Animações de layout
  static const Duration expandDuration = Duration(milliseconds: 300);
  static const Duration collapseDuration = Duration(milliseconds: 300);
  static const Duration resizeDuration = Duration(milliseconds: 300);

  // Animações de estado
  static const Duration stateChangeDuration = Duration(milliseconds: 300);
  static const Duration stateTransitionDuration = Duration(milliseconds: 300);
  static const Duration stateAnimationDuration = Duration(milliseconds: 300);
} 