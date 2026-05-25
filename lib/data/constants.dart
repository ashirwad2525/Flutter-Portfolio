import 'package:flutter/material.dart';

// ── Colors ──────────────────────────────────────────────────────────────────
class AKColors {
  static const bg      = Color(0xFF0C0C0C);
  static const fg      = Color(0xFFF0EDE6);
  static const dim     = Color(0xFF555555);
  static const line    = Color(0xFF1E1E1E);
  static const surface = Color(0xFF111111);
  static const accent  = Color(0xFFE8FF47);
  static const accentDark = Color(0xFF0C0C0C);
}

// ── Breakpoints ──────────────────────────────────────────────────────────────
class AKBreak {
  static const mobile  = 600.0;
  static const tablet  = 900.0;
  static const desktop = 1100.0;
}

// ── Data ─────────────────────────────────────────────────────────────────────
class SkillData {
  final String number, title;
  final List<String> items;
  const SkillData(this.number, this.title, this.items);
}

const skills = [
  SkillData('01', 'Flutter & Mobile', [
    'Flutter / Dart', 'State Management', 'Custom Animations',
    'Responsive UI', 'Web + iOS + Android',
  ]),
  SkillData('02', 'Backend & Cloud', [
    'Firebase / Firestore', 'Supabase', 'PostgreSQL',
    'REST APIs', 'Hive / Local Storage',
  ]),
  SkillData('03', 'AI & Vision', [
    'Python / PyTorch', 'YOLOv5', 'OpenCV',
    'AI API Integration', 'Video Analysis',
  ]),
  SkillData('04', 'Design & UX', [
    'Figma', 'Design Systems', 'Prototyping',
    'SaaS UI Patterns', 'Mobile-First',
  ]),
];

class ProjectData {
  final String index, category, title, description;
  final List<String> highlights, stack;
  final List<String?> assetImages; // null = placeholder
  const ProjectData({
    required this.index,
    required this.category,
    required this.title,
    required this.description,
    this.highlights = const [],
    required this.stack,
    this.assetImages = const [],
  });
}

final featuredProject = ProjectData(
  index: '01 / 08',
  category: 'Social · Fintech',
  title: 'Thrifler',
  description:
      'A social networking app to discover nearby events, join group meetups, and split outing expenses seamlessly. Think Meetup meets Splitwise — built entirely in Flutter.',
  highlights: [
    'Discover nearby social events & meetups',
    'Real-time expense splitting in groups',
    'Live chat and push notifications',
    'User profiles with interests & plans',
  ],
  stack: ['Flutter', 'Firebase', 'Firestore', 'REST APIs', 'Figma'],
  assetImages: [
    'assets/images/thrifler_home.jpeg',
    'assets/images/thrifler_event.jpeg',
    'assets/images/thrifler_profile.jpeg',
    'assets/images/thrifler_plans.jpeg',
  ],
);

final gridProjects = [
  ProjectData(
    index: '02 / 08',
    category: 'AI · Finance',
    title: 'BurnRate AI',
    description: 'Tracks your daily burn rate, predicts your "broke date", and fires financial risk alerts before things go sideways.',
    stack: ['Flutter', 'Firebase', 'AI', 'Charts'],
    assetImages: ['assets/images/burn1.png','assets/images/burn2.png','assets/images/burn3.png','assets/images/burn4.png'],  // ✅ matches your actual file
  ),
  ProjectData(
    index: '03 / 08',
    category: 'Productivity',
    title: 'TIMEX',
    description: 'Pomodoro timer, task scheduling, daily planning and productivity analytics — all offline-first built with Hive.',
    stack: ['Flutter', 'Hive DB', 'Charts', 'Notifications'],
    assetImages: ['assets/images/time1.jpg','assets/images/time2.jpg','assets/images/time3.jpg',],  // ✅ matches your actual file
  ),
  ProjectData(
    index: '04 / 08',
    category: 'AI · Finance',
    title: 'AI Expense Tracker',
    description: 'Auto-categorizes spending with AI, smart insights, offline-first with Supabase sync.',
    stack: ['Flutter', 'Supabase', 'AI', 'PostgreSQL'],
    assetImages: ['assets/images/expense1.jpg','assets/images/expense2.jpg','assets/images/expense3.jpg','assets/images/expense4.jpg'],  // ✅ matches your actual file
  ),
  ProjectData(
    index: '05 / 08',
    category: 'E - Commerce',
    title: 'Chronolux - Luxury',
    description: 'A Luxury watches E-Commerece Site',
    stack: ['Flutter', 'Supabase', 'AI Models'],
    assetImages: ['assets/images/watch1.png','assets/images/watch2.png','assets/images/watch3.png'],  // ✅ matches your actual file
  ),
];
final smallProjects = [
  ProjectData(
    index: '06',
    category: 'Deep Learning',
    title: "Activity Detection",
    description: 'Real-time surveillance using deep learning to flag suspicious activity from live streams.',
    stack: ['Python', 'PyTorch', 'OpenCV'],
  ),
  ProjectData(
    index: '07',
    category: 'Computer Vision',
    title: "God's Eye",
    description: 'YOLO weapon detection for ATMs and surveillance with real-time alerting.',
    stack: ['Python', 'YOLOv5', 'OpenCV'],
  ),
  ProjectData(
    index: '08',
    category: 'Flutter',
    title: "College Portal",
    description: 'Student management app for attendance, notices, events, and academic resources.',
    stack: ['Flutter', 'Firebase', 'Firestore'],
  ),
  const ProjectData(
    index: '—',
    category: 'More',
    title: "And More",
    description: 'Always building. Check GitHub for latest experiments and open-source work.',
    stack: [],
  ),
];

// ── Contact links ─────────────────────────────────────────────────────────────
class ContactLink {
  final String label, value, url;
  const ContactLink(this.label, this.value, this.url);
}

const contactLinks = [
  ContactLink('Email',    'ashirwadkathavate@gmail.com',         'mailto:asshirwadkathavate@gmail.com'),
  ContactLink('LinkedIn', 'linkedin.com/in/ashirwad_kathavate',     'www.linkedin.com/in/ashirwad-kathavate'),
  ContactLink('GitHub',   'github.com/ashirwad25',          'https://github.com/ashirwad2525'),
];

const marqueeItems = [
  'Flutter', 'Firebase', 'Supabase', 'PyTorch',
  'YOLOv5', 'PostgreSQL', 'OpenCV', 'Figma',
];
