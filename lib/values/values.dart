import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nimbus/presentation/pages/home/sections/statistics_section.dart';
import 'package:nimbus/presentation/widgets/buttons/social_button.dart';
import 'package:nimbus/presentation/widgets/buttons/social_button_2.dart';
import 'package:nimbus/presentation/widgets/nimbus_card.dart';
import 'package:nimbus/presentation/widgets/project_item.dart';
import 'package:nimbus/presentation/widgets/skill_card.dart';
import 'package:nimbus/presentation/widgets/skill_level.dart';

part 'colors.dart';
part 'app_icons.dart';
part 'borders.dart';
part 'images.dart';
part 'sizes.dart';
part 'strings.dart';
part 'styles.dart';
part 'data.dart';
part 'gradients.dart';
part 'decoration.dart';
part 'shadows.dart';
part 'radius.dart';
part 'text_theme_legacy.dart';
part 'design.dart';

/// A link shown as an icon (LinkedIn, GitHub, YouTube).
class SocialLink {
  final String label;
  final IconData icon;
  final String url;

  const SocialLink(this.label, this.icon, this.url);
}

/// A "What I do" card in the About section.
class ServiceData {
  final IconData icon;
  final String title;
  final String description;

  const ServiceData({
    required this.icon,
    required this.title,
    required this.description,
  });
}

/// A group of skills shown as chips.
class SkillGroupData {
  final IconData icon;
  final String title;
  final List<String> skills;

  const SkillGroupData({
    required this.icon,
    required this.title,
    required this.skills,
  });
}

/// A short fact with an icon (About section).
class FactData {
  final IconData icon;
  final String text;

  const FactData(this.icon, this.text);
}


class WorkExperienceData {
  final String company;
  final String position;
  final String duration;
  final List<String> responsibilities;
  final IconData icon;

  WorkExperienceData({
    required this.company,
    required this.position,
    required this.duration,
    required this.responsibilities,
    required this.icon,
  });
}

class EducationData {
  final String degree;
  final String institution;
  final String duration;
  final String? specialization;
  final IconData icon;

  EducationData({
    required this.degree,
    required this.institution,
    required this.duration,
    this.specialization,
    required this.icon,
  });
}

class AwardItemData {
  final String title;
  final IconData icon;
  final Color iconColor;
  final String? url;

  AwardItemData({
    required this.title,
    required this.icon,
    required this.iconColor,
    this.url,
  });
}