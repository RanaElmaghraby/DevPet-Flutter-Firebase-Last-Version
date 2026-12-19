class GithubRepoModel {
  final int id;
  final String name;
  final String fullName;
  final String description;
  final String url;
  final String language;
  final int stars;
  final bool isPrivate;

  final int ownerId;
  final String ownerUsername;
  final bool isFork;

  const GithubRepoModel({
    required this.id,
    required this.name,
    required this.fullName,
    required this.description,
    required this.url,
    required this.language,
    required this.stars,
    required this.isPrivate,
    required this.ownerId,
    required this.ownerUsername,
    required this.isFork,
  });

  factory GithubRepoModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return GithubRepoModel(
      id: json['id'],
      name: json['name'],
      fullName: json['full_name'],
      description: json['description'] ?? 'No description',
      url: json['html_url'],
      language: json['language'] ?? 'Unknown',
      stars: json['stargazers_count'] ?? 0,
      isPrivate: json['private'] ?? false,

      ownerId: json['owner']['id'],
      ownerUsername: json['owner']['login'],
      isFork: json['fork'] ?? false,
    );
  }
}