class GithubUserModel {
  final int id;
  final String username;
  final String name;
  final String avatarUrl;
  final int publicRepos;

  const GithubUserModel({
    required this.id,
    required this.username,
    required this.name,
    required this.avatarUrl,
    required this.publicRepos,
  });

  factory GithubUserModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return GithubUserModel(
      id: json['id'],
      username: json['login'],
      name: json['name'] ?? json['login'],
      avatarUrl: json['avatar_url'] ?? '',
      publicRepos: json['public_repos'] ?? 0,
    );
  }
}