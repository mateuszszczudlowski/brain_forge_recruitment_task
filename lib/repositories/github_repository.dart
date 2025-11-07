import '../models/github_repo.dart';
import '../services/i_github_api_service.dart';

abstract class IGithubRepository {
  Future<List<GithubRepo>> searchRepos(String query);
  Future<GithubRepo> getRepo(String owner, String name);
}

class GithubRepository implements IGithubRepository {
  final IGithubApiService api;

  GithubRepository({required this.api});

  @override
  Future<List<GithubRepo>> searchRepos(String query) => api.searchRepositories(query);

  @override
  Future<GithubRepo> getRepo(String owner, String name) => api.getRepository(owner, name);
}