import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';

const double _phoneWidth = 390;
const double _phoneHeight = 844;
const double _phoneRadius = 44;
const double _bezel = 10;

class WebMobileFrame extends StatelessWidget {
  const WebMobileFrame({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (!kIsWeb) return child;

    final screen = MediaQuery.of(context).size;
    final fitsNatively = screen.width <= _phoneWidth + 40;
    if (fitsNatively) return child;

    return ColoredBox(
      color: const Color(0xFFE7EAF0),
      child: Center(
        child: _PhoneShell(child: child),
      ),
    );
  }
}

class _PhoneShell extends StatelessWidget {
  const _PhoneShell({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: _phoneWidth + _bezel * 2,
      height: _phoneHeight + _bezel * 2,
      decoration: BoxDecoration(
        color: const Color(0xFF111418),
        borderRadius: BorderRadius.circular(_phoneRadius + _bezel),
        boxShadow: const [
          BoxShadow(
            color: Color(0x33000000),
            blurRadius: 40,
            spreadRadius: 2,
            offset: Offset(0, 18),
          ),
        ],
      ),
      padding: const EdgeInsets.all(_bezel),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(_phoneRadius),
        child: SizedBox(
          width: _phoneWidth,
          height: _phoneHeight,
          child: MediaQuery(
            data: MediaQuery.of(context).copyWith(
              size: const Size(_phoneWidth, _phoneHeight),
              devicePixelRatio: 3.0,
              padding: const EdgeInsets.only(top: 47, bottom: 34),
              viewPadding: const EdgeInsets.only(top: 47, bottom: 34),
              viewInsets: EdgeInsets.zero,
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}
