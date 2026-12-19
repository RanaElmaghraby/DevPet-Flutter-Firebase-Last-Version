import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/github_repo_model.dart';
import '../models/github_user_model.dart';
import '../models/problem_model.dart';
import '../screens/dashboard/dashboard_data.dart';
import '../utils/level_helper.dart';

class DatabaseService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Current user document
  DocumentReference<Map<String, dynamic>> get userRef {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      throw StateError('User is not logged in');
    }

    return _db.collection('users').doc(user.uid);
  }

  Map<String, dynamic> _getUserData(
    DocumentSnapshot<Map<String, dynamic>> snapshot,
  ) {
    final data = snapshot.data();

    if (data == null) {
      throw StateError('User profile not found');
    }

    return data;
  }

  // Dashboard
  Stream<DashboardData> getUserData(String uid) {
    return _db.collection('users').doc(uid).snapshots().map(
      (snapshot) => DashboardData.fromJson(_getUserData(snapshot)),
    );
  }

  // Learning
  Stream<List<String>> getCompletedTopics(String uid) {
    return _db.collection('users').doc(uid).snapshots().map(
      (snapshot) {
        final data = _getUserData(snapshot);

        return List<String>.from(data['completedTopics'] ?? []);
      },
    );
  }

  Future<bool> completeTopic(String topic) async {
    final ref = userRef;

    return _db.runTransaction<bool>((transaction) async {
      final snapshot = await transaction.get(ref);
      final data = _getUserData(snapshot);

      final completedTopics = List<String>.from(
        data['completedTopics'] ?? [],
      );

      if (completedTopics.contains(topic)) {
        return false;
      }

      completedTopics.add(topic);

      final topicsCount = completedTopics.length;
      final projectsCount = (data['projects'] as num?)?.toInt() ?? 0;

      final newLevel = LevelHelper.calculateLevel(
        projects: projectsCount,
        topics: topicsCount,
      );

      transaction.update(ref, {
        'completedTopics': completedTopics,
        'topicsLearned': topicsCount,
        'xp': FieldValue.increment(10),
        'level': newLevel,
      });

      return true;
    });
  }

  // GitHub
  Future<void> saveGithubAccount(GithubUserModel githubUser) async {
    final ref = userRef;

    await _db.runTransaction<void>((transaction) async {
      final snapshot = await transaction.get(ref);
      final data = _getUserData(snapshot);

      final savedId = data['githubUserId'];

      if (savedId != null && savedId != githubUser.id) {
        throw StateError('GitHub account already saved');
      }

      transaction.update(ref, {
        'githubUserId': githubUser.id,
        'githubUsername': githubUser.username,
        'githubName': githubUser.name,
        'githubAvatarUrl': githubUser.avatarUrl,
      });
    });
  }

  Stream<Map<String, dynamic>> getGithubData() {
    return userRef.snapshots().map(_getUserData);
  }

  Future<bool> addProject(GithubRepoModel repo) async {
    final ref = userRef;

    return _db.runTransaction<bool>((transaction) async {
      final snapshot = await transaction.get(ref);
      final data = _getUserData(snapshot);

      final githubUserId = data['githubUserId'];

      if (githubUserId == null) {
        throw StateError('Save your GitHub account first');
      }

      if (repo.ownerId != githubUserId) {
        throw StateError(
          'Repository does not match your GitHub account',
        );
      }

      if (repo.isPrivate || repo.isFork) {
        throw StateError('Repository is not eligible');
      }

      final completedProjects = List<Map<String, dynamic>>.from(
        data['completedProjects'] ?? [],
      );

      final alreadyAdded = completedProjects.any(
        (project) => project['id'] == repo.id,
      );

      if (alreadyAdded) {
        return false;
      }

      completedProjects.add({
        'id': repo.id,
        'name': repo.name,
        'fullName': repo.fullName,
        'url': repo.url,
        'description': repo.description,
        'language': repo.language,
        'ownerId': repo.ownerId,
      });

      final projectsCount =
          ((data['projects'] as num?)?.toInt() ?? 0) + 1;

      final topicsCount =
          (data['topicsLearned'] as num?)?.toInt() ?? 0;

      final newLevel = LevelHelper.calculateLevel(
        projects: projectsCount,
        topics: topicsCount,
      );

      transaction.update(ref, {
        'completedProjects': completedProjects,
        'projects': projectsCount,
        'level': newLevel,
      });

      return true;
    });
  }

  // Codeforces
  Future<void> saveCodeforcesHandle(String handle) async {
    final ref = userRef;

    await _db.runTransaction<void>((transaction) async {
      final snapshot = await transaction.get(ref);
      final data = _getUserData(snapshot);

      if (data['codeforcesHandle'] != null) {
        throw StateError('Account already saved');
      }

      transaction.update(ref, {
        'codeforcesHandle': handle,
      });
    });
  }

  Stream<Map<String, dynamic>> getCodeforcesData() {
    return userRef.snapshots().map(_getUserData);
  }

  Future<int> syncProblems(
    String handle,
    List<ProblemModel> problems,
  ) async {
    final ref = userRef;

    return _db.runTransaction<int>((transaction) async {
      final snapshot = await transaction.get(ref);
      final data = _getUserData(snapshot);

      if (data['codeforcesHandle'] != handle) {
        throw StateError('Account does not match');
      }

      final completedProblems = List<String>.from(
        data['completedProblems'] ?? [],
      ).toSet();

      final oldCount = completedProblems.length;

      completedProblems.addAll(
        problems.map((problem) => problem.id),
      );

      final newCount = completedProblems.length - oldCount;

      if (newCount == 0) {
        return 0;
      }

      transaction.update(ref, {
        'completedProblems': completedProblems.toList(),
        'solvedProblems': FieldValue.increment(newCount),
        'xp': FieldValue.increment(newCount * 5),
      });

      return newCount;
    });
  }
}