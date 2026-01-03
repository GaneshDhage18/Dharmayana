import 'dart:async';
import 'package:flutter/material.dart';

class CityConfirmedScreen extends StatefulWidget {
  final String city;
  final VoidCallback onDone;

  const CityConfirmedScreen({
    super.key,
    required this.city,
    required this.onDone,
  });

  @override
  State<CityConfirmedScreen> createState() => _CityConfirmedScreenState();
}

class _CityConfirmedScreenState extends State<CityConfirmedScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        widget.onDone(); // 👈 move to next onboarding screen
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        "City updated:\n${widget.city}",
        textAlign: TextAlign.center,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 22,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
