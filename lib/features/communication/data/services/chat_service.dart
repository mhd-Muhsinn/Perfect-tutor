import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ChatService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Get current logged-in user
  User? get currentUser => _auth.currentUser;

  String get currentUserId => currentUser?.uid ?? '';

 Future<List<String>> fetchTutorCourseIds() async {
    final snapshot = await _firestore
        .collection('courses')
        .where('tutors', arrayContains: currentUserId)
        .get();

    return snapshot.docs.map((d) => d.id).toList();
  }

  /// Fetch students enrolled in tutor courses
  Future<List<Map<String, dynamic>>> fetchStudentsForTutor() async {
    final tutorCourseIds = await fetchTutorCourseIds();

    if (tutorCourseIds.isEmpty) return [];

    final usersSnapshot = await _firestore.collection('users').get();

    final List<Map<String, dynamic>> students = [];

    for (var userDoc in usersSnapshot.docs) {
      final data = userDoc.data();

      final myCourses = List<String>.from(data['myCourses'] ?? []);

      // Check intersection
      final isStudent = myCourses.any(
        (courseId) => tutorCourseIds.contains(courseId),
      );

      if (isStudent) {
        students.add({
          'id': userDoc.id,
          'name': data['name'] ?? '',
          'email': data['email'] ?? '',
        });
      }
    }

    return students;
  }

  Future<String?> getAdminUid() async {
    try {
      final snapshot = await _firestore.collection('admins').get();

      if (snapshot.docs.isNotEmpty) {
        return snapshot.docs.first.id;
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }

  /// Send a chat message
  Future<void> sendMessage(String receiverId, String message) async {
    final String adminId = _auth.currentUser!.uid;
    final Timestamp timestamp = Timestamp.now();
    List<String> ids = [adminId, receiverId];
    String chatRoomID = _getChatId(adminId, receiverId);

    final newMessage = {
      'senderID': adminId,
      'receiverID': receiverId,
      'message': message,
      'timestamp': timestamp,
    };

    // 1️Add message
    await _firestore
        .collection('chat_rooms')
        .doc(chatRoomID)
        .collection('messages')
        .add(newMessage);

    // Update last message metadata
    await _firestore.collection('chat_rooms').doc(chatRoomID).set({
      'users': ids,
      'lastMessage': message,
      'lastMessageAt': timestamp,
      'lastSenderId': adminId,
    }, SetOptions(merge: true));
  }

  Stream<Map<String, dynamic>?> getLastMessageForUser(String otherUserId) {
    final String adminId = _auth.currentUser!.uid;

    final chatRoomID = _getChatId(adminId, otherUserId);

    return _firestore
        .collection('chat_rooms')
        .doc(chatRoomID)
        .snapshots()
        .map((doc) => doc.data());
  }

  /// Stream messages between current user and tutor
  Stream<QuerySnapshot> getMessages(otherUserID) {
    final String adminId = _auth.currentUser!.uid;

    String chatRoomID = _getChatId(adminId, otherUserID);

    return _firestore
        .collection("chat_rooms")
        .doc(chatRoomID)
        .collection("messages")
        .orderBy("timestamp", descending: false)
        .snapshots();
  }

  /// Generate unique chat ID between two users
  String _getChatId(String uid1, String uid2) {
    List<String> ids = [uid1, uid2];
    ids.sort();
    String chatRoomID = ids.join('_');
    return chatRoomID;
  }
}
