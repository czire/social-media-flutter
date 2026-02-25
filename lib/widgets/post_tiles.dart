import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../theme/app_theme.dart';

/// ─────────────────────────────────────────
/// PHASE 3 — COMPONENTS
/// TextPostTile & ImagePostTile
/// Reusable across Home and Profile screens.
/// ─────────────────────────────────────────

// ─── Shared: Author Row ────────────────────

class AuthorRow extends StatelessWidget {
  final MockUser author;
  final String timeAgo;
  final bool dense;

  const AuthorRow({
    super.key,
    required this.author,
    required this.timeAgo,
    this.dense = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: dense ? 16 : 18,
          backgroundColor: AppColors.divider,
          backgroundImage: NetworkImage(author.avatarUrl),
        ),
        SizedBox(width: dense ? 10 : 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(author.name, style: AppTextStyles.headerSmall),
              const SizedBox(height: 1),
              Row(
                children: [
                  Text(author.handle, style: AppTextStyles.captionMuted),
                  const Text(' · ', style: AppTextStyles.captionMuted),
                  Text(timeAgo, style: AppTextStyles.captionMuted),
                ],
              ),
            ],
          ),
        ),
        IconButton(
          icon: const Icon(
            Icons.more_horiz,
            color: AppColors.secondaryText,
            size: 20,
          ),
          onPressed: () {},
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
        ),
      ],
    );
  }
}

// ─── Shared: Action Row ────────────────────

class _ActionRow extends StatefulWidget {
  final int likes;
  final int comments;
  final bool initiallyLiked;

  const _ActionRow({
    required this.likes,
    required this.comments,
    required this.initiallyLiked,
  });

  @override
  State<_ActionRow> createState() => _ActionRowState();
}

class _ActionRowState extends State<_ActionRow> {
  late bool _liked;
  late int _likeCount;

  @override
  void initState() {
    super.initState();
    _liked = widget.initiallyLiked;
    _likeCount = widget.likes;
  }

  void _toggleLike() {
    setState(() {
      _liked = !_liked;
      _likeCount += _liked ? 1 : -1;
    });
  }

  String _formatCount(int count) {
    if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}k';
    }
    return count.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Like
        GestureDetector(
          onTap: _toggleLike,
          child: Row(
            children: [
              Icon(
                _liked ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                size: 18,
                color: _liked ? const Color(0xFFB85C5C) : AppColors.secondaryText,
              ),
              const SizedBox(width: 5),
              Text(
                _formatCount(_likeCount),
                style: AppTextStyles.captionMuted.copyWith(
                  color: _liked ? const Color(0xFFB85C5C) : null,
                  fontWeight: _liked ? FontWeight.w600 : null,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 20),
        // Comment
        Row(
          children: [
            const Icon(
              Icons.chat_bubble_outline_rounded,
              size: 17,
              color: AppColors.secondaryText,
            ),
            const SizedBox(width: 5),
            Text(_formatCount(widget.comments), style: AppTextStyles.captionMuted),
          ],
        ),
        const Spacer(),
        // Bookmark
        GestureDetector(
          onTap: () {},
          child: const Icon(
            Icons.bookmark_border_rounded,
            size: 19,
            color: AppColors.secondaryText,
          ),
        ),
      ],
    );
  }
}

// ─── TextPostTile ──────────────────────────

class TextPostTile extends StatelessWidget {
  final MockPost post;

  const TextPostTile({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.scaffoldBackground,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AuthorRow(author: post.author, timeAgo: post.timeAgo),
          const SizedBox(height: 16),
          Text(
            post.text ?? '',
            style: AppTextStyles.bodyBase,
          ),
          const SizedBox(height: 18),
          _ActionRow(
            likes: post.likes,
            comments: post.comments,
            initiallyLiked: post.isLiked,
          ),
        ],
      ),
    );
  }
}

// ─── ImagePostTile ─────────────────────────

class ImagePostTile extends StatelessWidget {
  final MockPost post;

  const ImagePostTile({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.scaffoldBackground,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 14),
            child: AuthorRow(author: post.author, timeAgo: post.timeAgo),
          ),
          // Full-width image
          AspectRatio(
            aspectRatio: 16 / 10,
            child: Image.network(
              post.imageUrl!,
              fit: BoxFit.cover,
              loadingBuilder: (_, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Container(
                  color: AppColors.divider,
                  child: const Center(
                    child: SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 1.5,
                        color: AppColors.accent,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 6),
            child: _ActionRow(
              likes: post.likes,
              comments: post.comments,
              initiallyLiked: post.isLiked,
            ),
          ),
          if (post.text != null && post.text!.isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 6, 20, 18),
              child: RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: '${post.author.name.split(' ').first}  ',
                      style: AppTextStyles.bodyBase.copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                      ),
                    ),
                    TextSpan(
                      text: post.text,
                      style: AppTextStyles.bodyBase.copyWith(fontSize: 14),
                    ),
                  ],
                ),
              ),
            )
          else
            const SizedBox(height: 18),
        ],
      ),
    );
  }
}

// ─── Profile Post Row (compact) ───────────

class ProfilePostTile extends StatelessWidget {
  final MockPost post;

  const ProfilePostTile({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    if (post.type == PostType.moment) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 16 / 10,
            child: Image.network(
              post.imageUrl!,
              fit: BoxFit.cover,
              loadingBuilder: (_, child, progress) {
                if (progress == null) return child;
                return Container(color: AppColors.divider);
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
            child: _PostMeta(post: post),
          ),
          const SizedBox(height: 20),
          const Divider(),
        ],
      );
    }

    // Thought
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(post.text ?? '', style: AppTextStyles.bodyBase),
              const SizedBox(height: 12),
              _PostMeta(post: post),
              const SizedBox(height: 20),
            ],
          ),
        ),
        const Divider(),
      ],
    );
  }
}

class _PostMeta extends StatelessWidget {
  final MockPost post;
  const _PostMeta({required this.post});

  String _fmt(int n) => n >= 1000 ? '${(n / 1000).toStringAsFixed(1)}k' : '$n';

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          post.isLiked ? Icons.favorite_rounded : Icons.favorite_border_rounded,
          size: 15,
          color: post.isLiked ? const Color(0xFFB85C5C) : AppColors.secondaryText,
        ),
        const SizedBox(width: 4),
        Text(_fmt(post.likes), style: AppTextStyles.captionMuted),
        const SizedBox(width: 14),
        const Icon(
          Icons.chat_bubble_outline_rounded,
          size: 14,
          color: AppColors.secondaryText,
        ),
        const SizedBox(width: 4),
        Text(_fmt(post.comments), style: AppTextStyles.captionMuted),
        const Spacer(),
        Text(post.timeAgo, style: AppTextStyles.captionMuted),
      ],
    );
  }
}
