import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'face_recognition_screen.dart';
import 'providers/face_recognition_providers.dart';

class FaceRecognitionFactory {
  static const String route = '/face_recognition';

  static Widget faceRecognition() {
    return MultiProvider(
      providers: FaceRecognitionProviders().execute(),
      child: const FaceRecognitionScreen(),
    );
  }
}
