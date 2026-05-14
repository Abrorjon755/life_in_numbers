import 'package:flutter/material.dart';

import '../../domain/entities/milestone_entity.dart';

IconData milestoneIconData(String iconName) => switch (iconName) {
  'school' => Icons.school_outlined,
  'work' => Icons.work_outline,
  'favorite' => Icons.favorite_outline,
  'flight' => Icons.flight_takeoff_outlined,
  'fitness' => Icons.fitness_center_outlined,
  'self' => Icons.person_outline,
  'star' => Icons.star_outline,
  _ => Icons.flag_outlined,
};

String defaultIconForCategory(MilestoneCategory category) => switch (category) {
  .education => 'school',
  .career => 'work',
  .relationship => 'favorite',
  .travel => 'flight',
  .health => 'fitness',
  .personal => 'self',
  .other => 'star',
};
