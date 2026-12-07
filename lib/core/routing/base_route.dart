import 'package:flutter/material.dart';

class BaseRoute extends PageRouteBuilder<dynamic> {
  BaseRoute({required this.page, super.settings})
    : super(
        pageBuilder: (context, animation, secondaryAnimation) => Stack(
          children: [page],
        ),
        transitionsBuilder: (context, animation, secondaryAnimation, widget) {
          const begin = 0.0;
          const end = 1.0;
          final tween = Tween(begin: begin, end: end);
          final curvedAnimation = CurvedAnimation(
            parent: animation,
            curve: Curves.linearToEaseOut,
          );
          return ScaleTransition(
            scale: tween.animate(curvedAnimation),
            child: widget,
          );
        },
      );
  final Widget page;
}
