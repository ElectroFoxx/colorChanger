import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:window_size/window_size.dart';

class ColorScreen extends StatefulWidget {
  const ColorScreen({super.key});

  @override
  State<ColorScreen> createState() => _ColorScreenState();
}

class _ColorScreenState extends State<ColorScreen> {
  Color _backgroundColor = Colors.white;
  double _fontIncrease = 1;
  FontWeight _fontWeight = FontWeight.normal;
  Timer? _fontResetTimer;

  void _setNewBackgroundColor() {
    setState(() {
      _backgroundColor = Color(
        (Random().nextDouble() * 0xFFFFFF).toInt(),
      ).withAlpha(255);
    });
  }

  void _updateFontValues() {
    setState(() {
      _fontIncrease += 1;

      if (_fontIncrease <= 5) {
        _fontWeight = FontWeight.w400;
      } else if (_fontIncrease <= 10) {
        _fontWeight = FontWeight.w500;
      } else if (_fontIncrease <= 15) {
        _fontWeight = FontWeight.w600;
      } else if (_fontIncrease <= 20) {
        _fontWeight = FontWeight.w700;
      } else if (_fontIncrease <= 25) {
        _fontWeight = FontWeight.w800;
      } else {
        _fontWeight = FontWeight.w900;
      }
    });

    _fontResetTimer?.cancel();
    _fontResetTimer = Timer(const Duration(seconds: 1), _resetFontValues);
  }

  void _updateWindowTitle() {
    String hexColor = _backgroundColor.toARGB32().toRadixString(16).substring(2).toUpperCase();
    String rgbColor = '(R:${(_backgroundColor.r * 255).round()}, G:${(_backgroundColor.g * 255).round()}, B:${(_backgroundColor.b * 255).round()})';
    String newTitle = 'Color Changer - #$hexColor $rgbColor';
    setWindowTitle(newTitle);
  }

  void _resetFontValues() {
    setState(() {
      _fontIncrease = 1;
      _fontWeight = FontWeight.normal;
    });
  }

  void _onBackgroundClicked() {
    _setNewBackgroundColor();
    _updateFontValues();
    _updateWindowTitle();
  }

  double get _fontSize {
    return 36 + log(_fontIncrease) * 10;
  }

  Color get _fontColor {
    final brightness = _backgroundColor.computeLuminance();
    return brightness > 0.5 ? Colors.black : Colors.white;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundColor,
      body: InkWell(
        splashColor: const Color.fromARGB(5, 200, 200, 200),
        highlightColor: const Color.fromARGB(0, 0, 0, 0),
        onTap: _onBackgroundClicked,
        child: SizedBox.expand(
          child: Center(
            child: AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 300),
              style: TextStyle(
                color: _fontColor,
                fontSize: _fontSize,
                fontWeight: _fontWeight,
                fontStyle: FontStyle.italic,
              ),
              child: const Text('Hello there'),
            )
          )
        ),
      ),
    );
  }

  @override
  void dispose() {
    _fontResetTimer?.cancel();
    super.dispose();
  }
}
