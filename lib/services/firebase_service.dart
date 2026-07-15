import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_storage/firebase_storage.dart';
import '../models/models.dart';
import 'dart:async';

class FirebaseService {
  final FirebaseDatabase _database = FirebaseDatabase.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;

  // User operations
  Future<void> saveUser(CoupleUser user) async {
    try {
      await _database.ref('users/${user.id}').set(user.toMap());
    } catch (e) {
      print('Error saving user: $e');
      rethrow;
    }
  }

  Future<CoupleUser?> getUser(String userId) async {
    try {
      final snapshot = await _database.ref('users/$userId').get();
      if (snapshot.exists) {
        return CoupleUser.fromMap(Map<String, dynamic>.from(snapshot.value as Map));
      }
    } catch (e) {
      print('Error getting user: $e');
    }
    return null;
  }

  Stream<CoupleUser?> getUserStream(String userId) {
    return _database.ref('users/$userId').onValue.map((event) {
      if (event.snapshot.exists) {
        return CoupleUser.fromMap(Map<String, dynamic>.from(event.snapshot.value as Map));
      }
      return null;
    });
  }

  // Relationship operations
  Future<void> saveRelationship(CoupleRelationship relationship) async {
    try {
      await _database.ref('relationships/${relationship.id}').set(relationship.toMap());
    } catch (e) {
      print('Error saving relationship: $e');
      rethrow;
    }
  }

  Stream<CoupleRelationship?> getRelationshipStream(String coupleId) {
    return _database.ref('relationships/$coupleId').onValue.map((event) {
      if (event.snapshot.exists) {
        return CoupleRelationship.fromMap(Map<String, dynamic>.from(event.snapshot.value as Map));
      }
      return null;
    });
  }

  // Game operations
  Future<void> startGameSession(GameSession session) async {
    try {
      await _database.ref('gameSessions/${session.id}').set(session.toMap());
    } catch (e) {
      print('Error starting game: $e');
      rethrow;
    }
  }

  Future<void> updateGameSession(GameSession session) async {
    try {
      await _database.ref('gameSessions/${session.id}').update(session.toMap());
    } catch (e) {
      print('Error updating game: $e');
      rethrow;
    }
  }

  Stream<GameSession?> getGameSessionStream(String sessionId) {
    return _database.ref('gameSessions/$sessionId').onValue.map((event) {
      if (event.snapshot.exists) {
        return GameSession.fromMap(Map<String, dynamic>.from(event.snapshot.value as Map));
      }
      return null;
    });
  }

  // Memory operations
  Future<void> saveMemory(SharedMemory memory) async {
    try {
      await _database.ref('memories/${memory.id}').set(memory.toMap());
    } catch (e) {
      print('Error saving memory: $e');
      rethrow;
    }
  }

  Stream<List<SharedMemory>> getMemoriesStream(String coupleId) {
    return _database.ref('memories').orderByChild('coupleId').equalTo(coupleId).onValue.map((event) {
      final List<SharedMemory> memories = [];
      if (event.snapshot.exists) {
        final data = Map<String, dynamic>.from(event.snapshot.value as Map);
        data.forEach((key, value) {
          memories.add(SharedMemory.fromMap(Map<String, dynamic>.from(value)));
        });
      }
      return memories;
    });
  }

  // Bucket list operations
  Future<void> saveBucketItem(BucketListItem item) async {
    try {
      await _database.ref('bucketList/${item.id}').set(item.toMap());
    } catch (e) {
      print('Error saving bucket item: $e');
      rethrow;
    }
  }

  Stream<List<BucketListItem>> getBucketListStream(String coupleId) {
    return _database.ref('bucketList').orderByChild('coupleId').equalTo(coupleId).onValue.map((event) {
      final List<BucketListItem> items = [];
      if (event.snapshot.exists) {
        final data = Map<String, dynamic>.from(event.snapshot.value as Map);
        data.forEach((key, value) {
          items.add(BucketListItem.fromMap(Map<String, dynamic>.from(value)));
        });
      }
      return items;
    });
  }

  // Mood tracking
  Future<void> updateUserMood(String userId, String mood, int score) async {
    try {
      await _database.ref('users/$userId').update({
        'mood': mood,
        'moodScore': score,
      });
    } catch (e) {
      print('Error updating mood: $e');
      rethrow;
    }
  }

  // Real-time game data
  Future<void> updateGameData(String sessionId, Map<String, dynamic> data) async {
    try {
      await _database.ref('gameSessions/$sessionId/gameData').update(data);
    } catch (e) {
      print('Error updating game data: $e');
      rethrow;
    }
  }

  Stream<Map<String, dynamic>> getGameDataStream(String sessionId) {
    return _database.ref('gameSessions/$sessionId/gameData').onValue.map((event) {
      if (event.snapshot.exists) {
        return Map<String, dynamic>.from(event.snapshot.value as Map);
      }
      return {};
    });
  }

  // Upload file
  Future<String> uploadFile(String path, List<int> fileData) async {
    try {
      final ref = _storage.ref(path);
      await ref.putData(Uint8List.fromList(fileData));
      return await ref.getDownloadURL();
    } catch (e) {
      print('Error uploading file: $e');
      rethrow;
    }
  }

  // Delete file
  Future<void> deleteFile(String url) async {
    try {
      await _storage.refFromURL(url).delete();
    } catch (e) {
      print('Error deleting file: $e');
      rethrow;
    }
  }
}
