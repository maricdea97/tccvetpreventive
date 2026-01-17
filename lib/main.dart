import 'package:flutter/material.dart';
import 'app.dart';
import '../features/feed_repository.dart';
import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();

  await FeedRepository.load();
  runApp(const MyApp());
}


