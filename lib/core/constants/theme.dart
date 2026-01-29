import 'package:flutter/material.dart';
import 'colors.dart';

ThemeData darkTheme = ThemeData.dark().copyWith(
  scaffoldBackgroundColor: bgColor,
  canvasColor: secondaryColor,
  textTheme: ThemeData.dark().textTheme.apply(
        bodyColor: Colors.white,
      ),
);
