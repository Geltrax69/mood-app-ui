import 'package:flutter/material.dart';
import 'theme.dart';

/// The user in the reference images. Avatar is initials, not the photo
/// in the reference — no photo asset was supplied.
class Profile {
  static const name = 'Paul Wilson';
  static const greeting = 'Paul';
  static const quote = 'Every day is a new opportunity for growth and positive change.';
}

enum Mood { happy, calm, sad, angry, anxious, sleepy }

extension MoodInfo on Mood {
  String get label => switch (this) {
        Mood.happy => 'Happy',
        Mood.calm => 'Calm',
        Mood.sad => 'Sad',
        Mood.angry => 'Angry',
        Mood.anxious => 'Anxious',
        Mood.sleepy => 'Sleepy',
      };

  /// Face background + selected-chip colour, from the reference.
  Color get color => switch (this) {
        Mood.happy => MoodTheme.pink,
        Mood.calm => MoodTheme.mint,
        Mood.sad => MoodTheme.sky,
        Mood.angry => const Color(0xFFF9A8A8),
        Mood.anxious => MoodTheme.sky,
        Mood.sleepy => const Color(0xFFD9C8F5),
      };

  Color get softColor => switch (this) {
        Mood.happy => MoodTheme.pinkSoft,
        Mood.calm => MoodTheme.mintSoft,
        _ => MoodTheme.skySoft,
      };
}

const List<String> worries = [
  'Sleepiness',
  'Sadness',
  'Anxiety',
  'Stress',
  'Loneliness',
  'Insomnia',
  'Anger',
  'Apathy',
  'Envy',
  'Other',
];

class Session {
  const Session({required this.title, required this.minutes, required this.tag, required this.dark, required this.tint});
  final String title;
  final int minutes;
  final String tag;
  final bool dark;
  final Color tint;
}

const List<Session> featuredSessions = [
  Session(title: 'Emotional\nBalance', minutes: 15, tag: '', dark: true, tint: MoodTheme.ink),
  Session(title: 'Calm\nRelaxation', minutes: 12, tag: '', dark: false, tint: Colors.white),
];

const List<Session> specialSessions = [
  Session(title: 'Morning Gratitude', minutes: 5, tag: 'Morning', dark: false, tint: MoodTheme.skySoft),
  Session(title: 'Serenity Before Sleep', minutes: 10, tag: 'Evening', dark: false, tint: Colors.white),
];

/// Mon–Sun mood level (0–1) for the profile chart, matching the
/// reference's shape: low Mon–Tue, peak Wed, dip Fri, rising to Sun.
const List<double> weekMood = [0.28, 0.32, 0.78, 0.58, 0.42, 0.62, 0.88];
const List<String> weekDays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
