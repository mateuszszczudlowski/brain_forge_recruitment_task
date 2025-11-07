import '../models/github_repo.dart';

abstract class IGithubApiService {
  Future<List<GithubRepo>> searchRepositories(String query);
  Future<GithubRepo> getRepository(String owner, String name);
}