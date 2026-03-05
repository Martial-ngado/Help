import 'package:flutter/material.dart';
import '../models/post_model.dart';

class AppState extends ChangeNotifier {
  List<Post> _posts = [];
  List<Comment> _comments = [];
  PostType? _filterType;
  String _searchQuery = '';
  bool _isLoading = false;

  List<Post> get posts {
    var filtered = _posts.where((p) {
      final matchType = _filterType == null || p.type == _filterType;
      final matchSearch = _searchQuery.isEmpty ||
          p.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          p.description.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          (p.personName?.toLowerCase().contains(_searchQuery.toLowerCase()) ?? false) ||
          p.location.toLowerCase().contains(_searchQuery.toLowerCase());
      return matchType && matchSearch;
    }).toList();
    filtered.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return filtered;
  }

  PostType? get filterType => _filterType;
  String get searchQuery => _searchQuery;
  bool get isLoading => _isLoading;

  int get missingCount => _posts.where((p) => p.type == PostType.missing && !p.isResolved).length;
  int get assistanceCount => _posts.where((p) => p.type == PostType.assistance && !p.isResolved).length;
  int get resolvedCount => _posts.where((p) => p.isResolved).length;

  AppState() {
    _loadMockData();
  }

  void setFilter(PostType? type) {
    _filterType = type;
    notifyListeners();
  }

  void setSearch(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void addPost(Post post) {
    _posts.insert(0, post);
    notifyListeners();
  }

  void markResolved(String postId) {
    final idx = _posts.indexWhere((p) => p.id == postId);
    if (idx != -1) {
      final post = _posts[idx];
      _posts[idx] = Post(
        id: post.id,
        type: PostType.found,
        title: post.title,
        description: post.description,
        authorName: post.authorName,
        authorAvatar: post.authorAvatar,
        imageUrl: post.imageUrl,
        location: post.location,
        createdAt: post.createdAt,
        urgency: post.urgency,
        isVerified: post.isVerified,
        shareCount: post.shareCount,
        contactCount: post.contactCount,
        isResolved: true,
        personName: post.personName,
        personAge: post.personAge,
        lastSeenDate: post.lastSeenDate,
        lastSeenLocation: post.lastSeenLocation,
        physicalDescription: post.physicalDescription,
        contactPhone: post.contactPhone,
        assistanceCategory: post.assistanceCategory,
        assistanceNeeds: post.assistanceNeeds,
      );
      notifyListeners();
    }
  }

  List<Comment> getCommentsForPost(String postId) {
    return _comments.where((c) => c.postId == postId).toList()
      ..sort((a, b) => a.createdAt.compareTo(b.createdAt));
  }

  void addComment(Comment comment) {
    _comments.add(comment);
    notifyListeners();
  }

  void incrementShare(String postId) {
    final idx = _posts.indexWhere((p) => p.id == postId);
    if (idx != -1) {
      _posts[idx].shareCount++;
      notifyListeners();
    }
  }

  void _loadMockData() {
    final now = DateTime.now();
    _posts = [
      Post(
        id: '1',
        type: PostType.missing,
        title: 'Missing: Amara Johnson, 8 years old',
        description: 'Amara was last seen near Riverside Elementary School. She was wearing a red dress with white polka dots and white sneakers. She has braided hair with blue beads.',
        authorName: 'David Johnson',
        authorAvatar: 'D',
        imageUrl: 'https://images.unsplash.com/photo-1595454223302-e74b03dd71cb?w=400',
        location: 'Riverside District, Abidjan',
        createdAt: now.subtract(const Duration(hours: 3)),
        urgency: UrgencyLevel.critical,
        isVerified: true,
        shareCount: 284,
        contactCount: 47,
        personName: 'Amara Johnson',
        personAge: 8,
        lastSeenDate: 'Today, around 2:00 PM',
        lastSeenLocation: 'Riverside Elementary School',
        physicalDescription: 'Light brown skin, braided hair with blue beads, about 4\'2" tall. Wearing red polka dot dress.',
        contactPhone: '+225 07 123 4567',
      ),
      Post(
        id: '2',
        type: PostType.assistance,
        title: 'Family needs food and shelter assistance',
        description: 'Single mother with 3 children (ages 2, 5, 7) displaced after a fire destroyed their home. Urgently need temporary shelter and food supplies. Any help is greatly appreciated.',
        authorName: 'Community Helper',
        authorAvatar: 'C',
        location: 'Cocody, Abidjan',
        createdAt: now.subtract(const Duration(hours: 5)),
        urgency: UrgencyLevel.high,
        isVerified: true,
        shareCount: 156,
        contactCount: 23,
        assistanceCategory: AssistanceCategory.shelter,
        assistanceNeeds: 'Temporary housing for family of 4, food supplies for at least 2 weeks, children\'s clothing sizes 2T, 5, and 7.',
        contactPhone: '+225 05 987 6543',
      ),
      Post(
        id: '3',
        type: PostType.missing,
        title: 'Missing: Elder Kofi Mensah, 72 years old',
        description: 'My grandfather wandered away from our home yesterday evening. He has dementia and may be confused. He was last seen wearing a grey boubou and brown sandals.',
        authorName: 'Ama Mensah',
        authorAvatar: 'A',
        location: 'Yopougon, Abidjan',
        createdAt: now.subtract(const Duration(hours: 18)),
        urgency: UrgencyLevel.critical,
        isVerified: false,
        shareCount: 412,
        contactCount: 89,
        personName: 'Kofi Mensah',
        personAge: 72,
        lastSeenDate: 'Yesterday, around 6:30 PM',
        lastSeenLocation: 'Marché de Yopougon area',
        physicalDescription: 'Elderly man, grey hair, dark complexion. About 5\'7". Has a scar on his left cheek. May look confused or disoriented.',
        contactPhone: '+225 01 456 7890',
      ),
      Post(
        id: '4',
        type: PostType.assistance,
        title: 'Homeless veteran needs medical care',
        description: 'Former soldier living on the streets needs urgent medical attention for a wound that has become infected. He refuses to go to hospital alone. Looking for someone with medical training or to accompany him.',
        authorName: 'Grace Ouédraogo',
        authorAvatar: 'G',
        location: 'Plateau, Abidjan',
        createdAt: now.subtract(const Duration(days: 1)),
        urgency: UrgencyLevel.high,
        isVerified: false,
        shareCount: 67,
        contactCount: 12,
        assistanceCategory: AssistanceCategory.medical,
        assistanceNeeds: 'Medical attention for infected wound, possible housing referral, clean clothing.',
        contactPhone: '+225 07 321 0987',
      ),
      Post(
        id: '5',
        type: PostType.missing,
        title: 'Missing teenager: Fatou Diallo, 16',
        description: 'Fatou left home on Friday morning for school and never returned. Police report filed. She is in 10th grade at Lycée Technique d\'Abidjan.',
        authorName: 'Ibrahim Diallo',
        authorAvatar: 'I',
        location: 'Treichville, Abidjan',
        createdAt: now.subtract(const Duration(days: 2)),
        urgency: UrgencyLevel.high,
        isVerified: true,
        shareCount: 923,
        contactCount: 134,
        personName: 'Fatou Diallo',
        personAge: 16,
        lastSeenDate: 'Friday, 7:30 AM',
        lastSeenLocation: 'Near Lycée Technique d\'Abidjan',
        physicalDescription: 'Slim, medium height (about 5\'4"), wearing school uniform - white blouse and navy skirt. Carries a blue backpack.',
        contactPhone: '+225 05 654 3210',
      ),
      Post(
        id: '6',
        type: PostType.assistance,
        title: 'Children need school supplies & uniforms',
        description: 'Supporting 12 orphaned children in a small group home. They start school next week but lack uniforms, notebooks, and basic supplies. Any donation or assistance is welcome.',
        authorName: 'Maison Espoir',
        authorAvatar: 'M',
        location: 'Abobo, Abidjan',
        createdAt: now.subtract(const Duration(days: 3)),
        urgency: UrgencyLevel.medium,
        isVerified: true,
        shareCount: 203,
        contactCount: 45,
        assistanceCategory: AssistanceCategory.other,
        assistanceNeeds: 'School uniforms (various sizes for children 6-14), notebooks, pens, backpacks, and school fees for 12 children.',
        contactPhone: '+225 01 789 0123',
      ),
      Post(
        id: '7',
        type: PostType.found,
        title: '✅ FOUND: Missing child returned safely',
        description: 'Thank you to everyone who shared and helped! Little Emmanuel was found safe at his aunt\'s house. He had walked there on his own. We are so grateful to this community!',
        authorName: 'Marie Kouassi',
        authorAvatar: 'M',
        location: 'Marcory, Abidjan',
        createdAt: now.subtract(const Duration(days: 4)),
        urgency: UrgencyLevel.low,
        isVerified: true,
        shareCount: 445,
        contactCount: 78,
        isResolved: true,
        personName: 'Emmanuel Kouassi',
        personAge: 6,
      ),
    ];

    _comments = [
      Comment(
        id: 'c1',
        postId: '1',
        authorName: 'Officer Bamba',
        authorAvatar: 'O',
        content: 'Police report filed. Unit dispatched to the area. Please call 110 with any information.',
        createdAt: now.subtract(const Duration(hours: 2)),
        isOfficial: true,
      ),
      Comment(
        id: 'c2',
        postId: '1',
        authorName: 'Neighbor Fatou',
        authorAvatar: 'N',
        content: 'I saw a child matching this description near the market around 3pm. She was asking people where her house was.',
        createdAt: now.subtract(const Duration(hours: 1, minutes: 30)),
      ),
      Comment(
        id: 'c3',
        postId: '2',
        authorName: 'Red Cross Abidjan',
        authorAvatar: 'R',
        content: 'We have capacity to assist. Please contact our emergency line at +225 20 22 22 22. We can provide temporary shelter.',
        createdAt: now.subtract(const Duration(hours: 4)),
        isOfficial: true,
      ),
    ];
  }
}
