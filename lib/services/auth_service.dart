import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService {

  final FirebaseAuth _auth = FirebaseAuth.instance;

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Register a new user
  Future<UserCredential> register({
    required String username,
    required String email,
    required String password,
  }) async {

    final credential =
        await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    await credential.user?.updateDisplayName(username);

    // Save user data in Firestore
    await _db.collection('users').doc(credential.user!.uid).set({

      'username': username,
      'email': email,
      'xp': 0,
      'streak': 0,
      'projects': 0,
      'solvedProblems': 0,
      'topicsLearned': 0,
      'completedTopics': [],
      'level': 1,
      'createdAt': FieldValue.serverTimestamp(),

    });

    return credential;
  }

  // Login
  Future<UserCredential> login({
    required String email,
    required String password,
  }) {
    return _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  // Logout
  Future<void> logout() {
    return _auth.signOut();
  }

  // Listen to authentication changes
  Stream<User?> get authStateChanges {
    return _auth.authStateChanges();
  }
}
