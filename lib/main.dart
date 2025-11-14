import 'package:flutter/material.dart';
import 'record_screen.dart';

void main() {
  runApp(const TractedAI());
}

class TractedAI extends StatelessWidget {
  const TractedAI({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TRACTED.AI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const RecordScreen(),
    );
  }
}

