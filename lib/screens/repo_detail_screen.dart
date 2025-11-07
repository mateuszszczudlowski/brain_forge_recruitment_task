import 'package:flutter/material.dart';
import '../models/github_repo.dart';
import '../repositories/github_repository.dart';
import '../services/i_github_api_service.dart';
import '../di/injector.dart';

class RepoDetailScreen extends StatefulWidget {
  final String owner;
  final String name;

  const RepoDetailScreen({super.key, required this.owner, required this.name});

  @override
  State<RepoDetailScreen> createState() => _RepoDetailScreenState();
}

class _RepoDetailScreenState extends State<RepoDetailScreen> {
  late final IGithubRepository _repo;
  GithubRepo? _data;
  String? _error;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _repo = GithubRepository(api: getIt<IGithubApiService>());
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final repo = await _repo.getRepo(widget.owner, widget.name);
      setState(() {
        _data = repo;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
      });
    } finally {
      setState(() {
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('${widget.owner}/${widget.name}')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? Center(child: Text('Błąd: $_error'))
              : _data == null
                  ? const Center(child: Text('Brak danych'))
                  : _RepoDetail(repo: _data!),
    );
  }
}

class _RepoDetail extends StatelessWidget {
  final GithubRepo repo;
  const _RepoDetail({required this.repo});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundImage: NetworkImage(repo.ownerAvatarUrl),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(repo.fullName, style: Theme.of(context).textTheme.titleMedium),
                    Text(repo.language ?? '-', style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
              )
            ],
          ),
          const SizedBox(height: 16),
          Text(repo.description ?? '-', style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 16),
          Wrap(spacing: 16, children: [
            Row(mainAxisSize: MainAxisSize.min, children: [
              const Icon(Icons.star, color: Colors.amber),
              const SizedBox(width: 4),
              Text('${repo.stargazersCount}')
            ]),
            Row(mainAxisSize: MainAxisSize.min, children: [
              const Icon(Icons.call_split),
              const SizedBox(width: 4),
              Text('${repo.forksCount}')
            ]),
          ]),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () {
              // Open in browser
              // In mobile, use url_launcher; here we just show a snackbar to keep deps lean.
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('URL: ${repo.htmlUrl}')),
              );
            },
            icon: const Icon(Icons.open_in_browser),
            label: const Text('Otwórz w przeglądarce'),
          )
        ],
      ),
    );
  }
}