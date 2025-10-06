import 'package:flutter/cupertino.dart';

class Subject {
  final String id;
  final String name;
  final IconData icon;
  final Color color;
  final double progress;
  final String teacher;
  final String description;
  final List<VideoLecture> videos;

  Subject({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
    required this.progress,
    required this.teacher,
    required this.description,
    required this.videos,
  });
}

class VideoLecture {
  final String id;
  final String title;
  final String description;
  final String duration;
  final String videoUrl; // Network URL
  final String thumbnailUrl;
  final bool isCompleted;
  final bool isLocked;
  final int chapterNumber;

  VideoLecture({
    required this.id,
    required this.title,
    required this.description,
    required this.duration,
    required this.videoUrl,
    required this.thumbnailUrl,
    required this.isCompleted,
    required this.isLocked,
    required this.chapterNumber,
  });
}