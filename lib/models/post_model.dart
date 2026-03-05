import 'package:flutter/material.dart';

enum PostType { missing, assistance, found }
enum UrgencyLevel { critical, high, medium, low }
enum AssistanceCategory { food, shelter, medical, clothing, transportation, financial, other }

class Post {
  final String id;
  final PostType type;
  final String title;
  final String description;
  final String authorName;
  final String authorAvatar;
  final String? imageUrl;
  final String location;
  final DateTime createdAt;
  final UrgencyLevel urgency;
  final bool isVerified;
  int shareCount;
  int contactCount;
  bool isResolved;

  // Missing person specific
  final String? personName;
  final int? personAge;
  final String? lastSeenDate;
  final String? lastSeenLocation;
  final String? physicalDescription;
  final String? contactPhone;

  // Assistance specific
  final AssistanceCategory? assistanceCategory;
  final String? assistanceNeeds;

  Post({
    required this.id,
    required this.type,
    required this.title,
    required this.description,
    required this.authorName,
    required this.authorAvatar,
    this.imageUrl,
    required this.location,
    required this.createdAt,
    required this.urgency,
    this.isVerified = false,
    this.shareCount = 0,
    this.contactCount = 0,
    this.isResolved = false,
    this.personName,
    this.personAge,
    this.lastSeenDate,
    this.lastSeenLocation,
    this.physicalDescription,
    this.contactPhone,
    this.assistanceCategory,
    this.assistanceNeeds,
  });
}

class Comment {
  final String id;
  final String postId;
  final String authorName;
  final String authorAvatar;
  final String content;
  final DateTime createdAt;
  final bool isOfficial;

  Comment({
    required this.id,
    required this.postId,
    required this.authorName,
    required this.authorAvatar,
    required this.content,
    required this.createdAt,
    this.isOfficial = false,
  });
}

extension PostTypeExtension on PostType {
  String get label {
    switch (this) {
      case PostType.missing:
        return 'Missing Person';
      case PostType.assistance:
        return 'Needs Assistance';
      case PostType.found:
        return 'Found / Resolved';
    }
  }

  Color get color {
    switch (this) {
      case PostType.missing:
        return const Color(0xFFE8472A);
      case PostType.assistance:
        return const Color(0xFF2563EB);
      case PostType.found:
        return const Color(0xFF16A34A);
    }
  }

  IconData get icon {
    switch (this) {
      case PostType.missing:
        return Icons.person_search_rounded;
      case PostType.assistance:
        return Icons.volunteer_activism_rounded;
      case PostType.found:
        return Icons.check_circle_rounded;
    }
  }
}

extension UrgencyExtension on UrgencyLevel {
  String get label {
    switch (this) {
      case UrgencyLevel.critical:
        return 'CRITICAL';
      case UrgencyLevel.high:
        return 'HIGH';
      case UrgencyLevel.medium:
        return 'MEDIUM';
      case UrgencyLevel.low:
        return 'LOW';
    }
  }

  Color get color {
    switch (this) {
      case UrgencyLevel.critical:
        return const Color(0xFFDC2626);
      case UrgencyLevel.high:
        return const Color(0xFFEA580C);
      case UrgencyLevel.medium:
        return const Color(0xFFCA8A04);
      case UrgencyLevel.low:
        return const Color(0xFF16A34A);
    }
  }
}

extension AssistanceCategoryExtension on AssistanceCategory {
  String get label {
    switch (this) {
      case AssistanceCategory.food:
        return 'Food';
      case AssistanceCategory.shelter:
        return 'Shelter';
      case AssistanceCategory.medical:
        return 'Medical';
      case AssistanceCategory.clothing:
        return 'Clothing';
      case AssistanceCategory.transportation:
        return 'Transportation';
      case AssistanceCategory.financial:
        return 'Financial';
      case AssistanceCategory.other:
        return 'Other';
    }
  }

  IconData get icon {
    switch (this) {
      case AssistanceCategory.food:
        return Icons.restaurant_rounded;
      case AssistanceCategory.shelter:
        return Icons.home_rounded;
      case AssistanceCategory.medical:
        return Icons.medical_services_rounded;
      case AssistanceCategory.clothing:
        return Icons.checkroom_rounded;
      case AssistanceCategory.transportation:
        return Icons.directions_car_rounded;
      case AssistanceCategory.financial:
        return Icons.attach_money_rounded;
      case AssistanceCategory.other:
        return Icons.help_rounded;
    }
  }
}
