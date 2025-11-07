import 'package:flutter/material.dart';
import '../models/github_repo.dart';

class RepoListItem extends StatelessWidget {
  final GithubRepo repo;
  final VoidCallback? onTap;

  const RepoListItem({super.key, required this.repo, this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundImage: NetworkImage(repo.ownerAvatarUrl),
      ),
      title: Text(repo.fullName, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: Text(
        repo.description ?? '-',
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.star, color: Colors.amber, size: 18),
          const SizedBox(width: 4),
          Text('${repo.stargazersCount}'),
        ],
      ),
      onTap: onTap,
    );
  }
}