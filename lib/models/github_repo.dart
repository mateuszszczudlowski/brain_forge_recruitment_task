class GithubRepo {
  final int id;
  final String name;
  final String fullName;
  final String? description;
  final int stargazersCount;
  final int forksCount;
  final String? language;
  final String ownerLogin;
  final String ownerAvatarUrl;
  final String htmlUrl;

  GithubRepo({
    required this.id,
    required this.name,
    required this.fullName,
    required this.description,
    required this.stargazersCount,
    required this.forksCount,
    required this.language,
    required this.ownerLogin,
    required this.ownerAvatarUrl,
    required this.htmlUrl,
  });

  factory GithubRepo.fromJson(Map<String, dynamic> json) {
    final owner = json['owner'] as Map<String, dynamic>? ?? {};
    return GithubRepo(
      id: json['id'] as int,
      name: json['name'] as String,
      fullName: json['full_name'] as String,
      description: json['description'] as String?,
      stargazersCount: json['stargazers_count'] as int? ?? 0,
      forksCount: json['forks_count'] as int? ?? 0,
      language: json['language'] as String?,
      ownerLogin: owner['login'] as String? ?? '',
      ownerAvatarUrl: owner['avatar_url'] as String? ?? '',
      htmlUrl: json['html_url'] as String? ?? '',
    );
  }
}