import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/sanitary_alert.dart';
import '../models/research_post.dart';
import '../models/comment.dart';

class FeedRepository {
  
  static final List<SanitaryAlert> alerts = [];
  static final List<ResearchPost> researches = [];

  
  static const String _alertsKey = 'vetpreventive_alerts';
  static const String _researchKey = 'vetpreventive_researches';

 
  static Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();

    final alertsJson = prefs.getString(_alertsKey);
    final researchJson = prefs.getString(_researchKey);

    if (alertsJson != null) {
      final List decoded = jsonDecode(alertsJson);
      alerts
        ..clear()
        ..addAll(
          decoded.map((e) => SanitaryAlert.fromJson(e)),
        );
    }

    if (researchJson != null) {
      final List decoded = jsonDecode(researchJson);
      researches
        ..clear()
        ..addAll(
          decoded.map((e) => ResearchPost.fromJson(e)),
        );
    }
  }


  static Future<void> save() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(
      _alertsKey,
      jsonEncode(alerts.map((e) => e.toJson()).toList()),
    );

    await prefs.setString(
      _researchKey,
      jsonEncode(researches.map((e) => e.toJson()).toList()),
    );
  }

  
  static Future<void> addAlert(SanitaryAlert alert) async {
    alerts.insert(0, alert); // mais recente primeiro
    await save();
  }

  static Future<void> addResearch(ResearchPost post) async {
    researches.insert(0, post);
    await save();
  }

  
  static Future<void> addCommentToResearch(
    ResearchPost post,
    Comment comment,
  ) async {
    post.comments.add(comment);
    await save();
  }

  
  static Future<void> addCommentToAlert(
    SanitaryAlert alert,
    Comment comment,
  ) async {
    alert.comments.add(comment);
    await save();
  }


  static Future<void> clearAll() async {
    alerts.clear();
    researches.clear();

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_alertsKey);
    await prefs.remove(_researchKey);
  }
}


