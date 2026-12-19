import 'package:dio/dio.dart';

import '../models/github_repo_model.dart';
import '../models/github_user_model.dart';

class GithubService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.github.com',
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      headers: {
        'Accept': 'application/vnd.github+json',
      },
    ),
  );

  // Validate GitHub username
  static bool isValidUsername(String username) {
    return RegExp(
      r'^[a-zA-Z0-9]+(?:-[a-zA-Z0-9]+)*$',
    ).hasMatch(username.trim()) &&
        username.trim().length <= 39;
  }

  // Validate repository URL
  static bool isValidRepoUrl(String url) {
    final uri = Uri.tryParse(url.trim());

    if (uri == null) return false;

    return uri.scheme == 'https' &&
        uri.host.toLowerCase() == 'github.com' &&
        uri.pathSegments
                .where((part) => part.isNotEmpty)
                .length ==
            2;
  }

  // Get GitHub user information
  Future<GithubUserModel> getUser(
    String username,
  ) async {
    if (!isValidUsername(username)) {
      throw Exception('Invalid GitHub username');
    }

    try {
      final response = await _dio.get(
        '/users/${Uri.encodeComponent(username.trim())}',
      );

      final data = Map<String, dynamic>.from(
        response.data,
      );

      if (data['type'] != 'User') {
        throw Exception(
          'Please enter a personal GitHub account',
        );
      }

      return GithubUserModel.fromJson(data);

    } on DioException catch (e) {
      throw Exception(
        handleError(e, 'GitHub account not found'),
      );
    }
  }

  // Get repository information
  Future<GithubRepoModel> getRepository(
    String url, {
    int? expectedOwnerId,
  }) async {
    if (!isValidRepoUrl(url)) {
      throw Exception('Invalid GitHub repository URL');
    }

    final uri = Uri.parse(url.trim());

    final parts = uri.pathSegments
        .where((part) => part.isNotEmpty)
        .toList();

    final owner = Uri.encodeComponent(parts[0]);

    final repo = Uri.encodeComponent(
      parts[1].replaceFirst(RegExp(r'\.git$'), ''),
    );

    try {
      final response = await _dio.get(
        '/repos/$owner/$repo',
      );

      final repository = GithubRepoModel.fromJson(
        Map<String, dynamic>.from(response.data),
      );

      if (repository.isPrivate) {
        throw Exception(
          'Repository must be public',
        );
      }

      if (repository.isFork) {
        throw Exception(
          'Forked repositories are not allowed',
        );
      }

      if (expectedOwnerId != null &&
          repository.ownerId != expectedOwnerId) {
        throw Exception(
          'This repository does not belong to your saved GitHub account',
        );
      }

      return repository;

    } on DioException catch (e) {
      throw Exception(
        handleError(
          e,
          'Repository not found or not public',
        ),
      );
    }
  }

  // Handle API errors
  String handleError(
    DioException e,
    String notFoundMessage,
  ) {
    final statusCode = e.response?.statusCode;

    if (statusCode == 404) {
      return notFoundMessage;
    }

    if (statusCode == 403 || statusCode == 429) {
      return 'GitHub API limit reached or access denied';
    }

    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout) {
      return 'Connection timeout. Try again.';
    }

    return 'Unable to connect to GitHub. Try again.';
  }
}