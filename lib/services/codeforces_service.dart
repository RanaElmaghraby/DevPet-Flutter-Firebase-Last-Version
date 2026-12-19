import 'package:dio/dio.dart';
import '../models/problem_model.dart';

class CodeforcesService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://codeforces.com/api',
      connectTimeout: const Duration(seconds: 20),
      receiveTimeout: const Duration(seconds: 20),
    ),
  );

  // Check if account exists
  Future<String> getUser(String handle) async {
    final response = await _dio.get(
      '/user.info',
      queryParameters: {'handles': handle.trim()},
    );

    if (response.data['status'] != 'OK') {
      throw Exception('Codeforces account not found');
    }

    return response.data['result'][0]['handle'];
  }

  // Get accepted problems
  Future<List<ProblemModel>> getSolvedProblems(
    String handle,
  ) async {
    final response = await _dio.get(
      '/user.status',
      queryParameters: {'handle': handle},
    );

    if (response.data['status'] != 'OK') {
      throw Exception('Unable to load problems');
    }

    final submissions = response.data['result'] as List;

    final problems = <String, ProblemModel>{};

    for (final submission in submissions) {
      if (submission['verdict'] == 'OK') {
        final data = submission['problem'];

        if (data['contestId'] == null) continue;

        final problem = ProblemModel.fromJson(
          Map<String, dynamic>.from(data),
        );

        problems[problem.id] = problem;
      }
    }

    return problems.values.toList();
  }
}