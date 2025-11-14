import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/services.dart';
import 'package:tflite_flutter/tflite_flutter.dart';

class AIEngine {
  Future<String> classify(String filePath) async {
    final interpreter = await Interpreter.fromAsset('assets/model/murmur_classifier.tflite');

    // Load audio file
    final fileBytes = File(filePath).readAsBytesSync();

    // Fake preprocessing: convert WAV → float32 tensor
    // (Replace with real preprocessing later)
    Float32List audioData = Float32List(fileBytes.length);
    for (int i = 0; i < fileBytes.length; i++) {
      audioData[i] = fileBytes[i] / 255.0;
    }

    final output = List.filled(3, 0.0).reshape([1, 3]);
    final input = audioData.reshape([1, audioData.length]);

    interpreter.run(input, output);

    // Read labels
    final labelsRaw = await rootBundle.loadString('assets/model/labels.txt');
    final labels = labelsRaw.split('\n');

    int best = 0;
    double bestScore = 0;
    for (int i = 0; i < output[0].length; i++) {
      if (output[0][i] > bestScore) {
        best = i;
        bestScore = output[0][i];
      }
    }

    return labels[best];
  }
}
