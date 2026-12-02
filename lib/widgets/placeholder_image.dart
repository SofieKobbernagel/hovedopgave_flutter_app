import 'package:flutter/material.dart';

Widget placeholder(double? height, double? width) {
    return Container(
      height: height,
      width: width,
      color: Colors.grey[300],
      child: const Icon(Icons.person, size: 50, color: Colors.white),
    );
  }