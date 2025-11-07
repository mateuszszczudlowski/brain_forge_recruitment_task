import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/github_repo.dart';
import 'i_github_api_service.dart';

class GithubApiServiceAdapter implements IGithubApiService {
  const GithubApiServiceAdapter();

  static const String _baseUrl = 'https://api.github.com';

  @override
  Future<List<GithubRepo>> searchRepositories(String query) async {
    final uri = Uri.parse('$_baseUrl/search/repositories?q=$query&per_page=30');
    final res = await http.get(uri, headers: {
      'Accept': 'application/vnd.github+json',
    });
    if (res.statusCode != 200) {
      throw Exception('GitHub search failed: ${res.statusCode}');
    }
    final decoded = jsonDecode(res.body) as Map<String, dynamic>;
    final items = decoded['items'] as List<dynamic>? ?? [];
    return items
        .whereType<Map<String, dynamic>>()
        .map(GithubRepo.fromJson)
        .toList();
  }

  @override
  Future<GithubRepo> getRepository(String owner, String name) async {
    final uri = Uri.parse('$_baseUrl/repos/$owner/$name');
    final res = await http.get(uri, headers: {
      'Accept': 'application/vnd.github+json',
    });
    if (res.statusCode != 200) {
      throw Exception('GitHub repo fetch failed: ${res.statusCode}');
    }
    final decoded = jsonDecode(res.body) as Map<String, dynamic>;
    return GithubRepo.fromJson(decoded);
  }
}