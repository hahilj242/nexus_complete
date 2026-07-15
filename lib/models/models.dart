import 'package:cloud_firestore/cloud_firestore.dart';

class CoupleUser {
  final String id;
  final String name;
  final String email;
  final String? photoUrl;
  final String partnerId;
  final DateTime createdAt;
  final String mood; // happy, sad, excited, tired, stressed
  final int moodScore; // 1-10

  CoupleUser({
    required this.id,
    required this.name,
    required this.email,
    this.photoUrl,
    required this.partnerId,
    required this.createdAt,
    this.mood = 'happy',
    this.moodScore = 7,
  });

  factory CoupleUser.fromMap(Map<String, dynamic> map) {
    return CoupleUser(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      photoUrl: map['photoUrl'],
      partnerId: map['partnerId'] ?? '',
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      mood: map['mood'] ?? 'happy',
      moodScore: map['moodScore'] ?? 7,
    );
  }

  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'email': email,
    'photoUrl': photoUrl,
    'partnerId': partnerId,
    'createdAt': createdAt,
    'mood': mood,
    'moodScore': moodScore,
  };
}

class CoupleRelationship {
  final String id;
  final String user1Id;
  final String user2Id;
  final DateTime startDate;
  final DateTime? connectedDate;
  final String status; // pending, connected, ended
  final List<String> sharedMemories;
  final List<String> sharedGoals;

  CoupleRelationship({
    required this.id,
    required this.user1Id,
    required this.user2Id,
    required this.startDate,
    this.connectedDate,
    this.status = 'pending',
    this.sharedMemories = const [],
    this.sharedGoals = const [],
  });

  factory CoupleRelationship.fromMap(Map<String, dynamic> map) {
    return CoupleRelationship(
      id: map['id'] ?? '',
      user1Id: map['user1Id'] ?? '',
      user2Id: map['user2Id'] ?? '',
      startDate: (map['startDate'] as Timestamp?)?.toDate() ?? DateTime.now(),
      connectedDate: (map['connectedDate'] as Timestamp?)?.toDate(),
      status: map['status'] ?? 'pending',
      sharedMemories: List<String>.from(map['sharedMemories'] ?? []),
      sharedGoals: List<String>.from(map['sharedGoals'] ?? []),
    );
  }

  Map<String, dynamic> toMap() => {
    'id': id,
    'user1Id': user1Id,
    'user2Id': user2Id,
    'startDate': startDate,
    'connectedDate': connectedDate,
    'status': status,
    'sharedMemories': sharedMemories,
    'sharedGoals': sharedGoals,
  };
}

class GameSession {
  final String id;
  final String gameType;
  final String user1Id;
  final String user2Id;
  final DateTime startedAt;
  final DateTime? endedAt;
  final String status; // playing, ended
  final Map<String, dynamic> gameData;
  final Map<String, int> scores;

  GameSession({
    required this.id,
    required this.gameType,
    required this.user1Id,
    required this.user2Id,
    required this.startedAt,
    this.endedAt,
    this.status = 'playing',
    this.gameData = const {},
    this.scores = const {},
  });

  factory GameSession.fromMap(Map<String, dynamic> map) {
    return GameSession(
      id: map['id'] ?? '',
      gameType: map['gameType'] ?? '',
      user1Id: map['user1Id'] ?? '',
      user2Id: map['user2Id'] ?? '',
      startedAt: (map['startedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      endedAt: (map['endedAt'] as Timestamp?)?.toDate(),
      status: map['status'] ?? 'playing',
      gameData: Map<String, dynamic>.from(map['gameData'] ?? {}),
      scores: Map<String, int>.from(map['scores'] ?? {}),
    );
  }

  Map<String, dynamic> toMap() => {
    'id': id,
    'gameType': gameType,
    'user1Id': user1Id,
    'user2Id': user2Id,
    'startedAt': startedAt,
    'endedAt': endedAt,
    'status': status,
    'gameData': gameData,
    'scores': scores,
  };
}

class SharedMemory {
  final String id;
  final String userId;
  final String coupleId;
  final String title;
  final String description;
  final List<String> mediaUrls;
  final DateTime createdAt;
  final String? voiceNoteUrl;

  SharedMemory({
    required this.id,
    required this.userId,
    required this.coupleId,
    required this.title,
    required this.description,
    this.mediaUrls = const [],
    required this.createdAt,
    this.voiceNoteUrl,
  });

  factory SharedMemory.fromMap(Map<String, dynamic> map) {
    return SharedMemory(
      id: map['id'] ?? '',
      userId: map['userId'] ?? '',
      coupleId: map['coupleId'] ?? '',
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      mediaUrls: List<String>.from(map['mediaUrls'] ?? []),
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      voiceNoteUrl: map['voiceNoteUrl'],
    );
  }

  Map<String, dynamic> toMap() => {
    'id': id,
    'userId': userId,
    'coupleId': coupleId,
    'title': title,
    'description': description,
    'mediaUrls': mediaUrls,
    'createdAt': createdAt,
    'voiceNoteUrl': voiceNoteUrl,
  };
}

class BucketListItem {
  final String id;
  final String coupleId;
  final String title;
  final String description;
  final bool completed;
  final DateTime createdAt;
  final DateTime? completedAt;

  BucketListItem({
    required this.id,
    required this.coupleId,
    required this.title,
    required this.description,
    this.completed = false,
    required this.createdAt,
    this.completedAt,
  });

  factory BucketListItem.fromMap(Map<String, dynamic> map) {
    return BucketListItem(
      id: map['id'] ?? '',
      coupleId: map['coupleId'] ?? '',
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      completed: map['completed'] ?? false,
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      completedAt: (map['completedAt'] as Timestamp?)?.toDate(),
    );
  }

  Map<String, dynamic> toMap() => {
    'id': id,
    'coupleId': coupleId,
    'title': title,
    'description': description,
    'completed': completed,
    'createdAt': createdAt,
    'completedAt': completedAt,
  };
}
