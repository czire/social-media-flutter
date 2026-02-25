import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../theme/app_theme.dart';
import '../widgets/post_tiles.dart';

/// ─────────────────────────────────────────
/// PROFILE SCREEN
/// Large CircleAvatar, bold name, bio in
/// SecondaryText, stats row, unified post list.
/// ─────────────────────────────────────────

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // ── App Bar ──
          SliverAppBar(
            pinned: true,
            backgroundColor: AppColors.scaffoldBackground,
            elevation: 0,
            scrolledUnderElevation: 0,
            title: Text(currentUser.handle, style: AppTextStyles.appBarTitle),
            actions: [
              IconButton(
                icon: const Icon(Icons.settings_outlined, size: 22),
                onPressed: () {},
              ),
              const SizedBox(width: 4),
            ],
          ),

          // ── Profile Header ──
          SliverToBoxAdapter(child: _ProfileHeader()),

          // ── Posts Section Label ──
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Divider(height: 1),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                  child: Text(
                    'POSTS',
                    style: AppTextStyles.captionMuted.copyWith(
                      letterSpacing: 1.2,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                const Divider(height: 1),
              ],
            ),
          ),

          // ── Unified Post List ──
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (_, i) => ProfilePostTile(post: profilePosts[i]),
              childCount: profilePosts.length,
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 80)),
        ],
      ),
    );
  }
}

// ─── Profile Header ────────────────────────

class _ProfileHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              // Avatar
              CircleAvatar(
                radius: 44,
                backgroundColor: AppColors.divider,
                backgroundImage:
                    NetworkImage(currentUser.avatarUrl),
              ),
              const Spacer(),
              // Edit Button
              OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppColors.divider, width: 1.5),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                  foregroundColor: AppColors.primaryText,
                ),
                child: const Text(
                  'Edit Profile',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.2,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Name
          Text(currentUser.name, style: AppTextStyles.headerMedium),
          const SizedBox(height: 2),
          Text(currentUser.handle, style: AppTextStyles.captionMuted),
          const SizedBox(height: 12),
          // Bio
          Text(
            currentUser.bio,
            style: AppTextStyles.bodyBase.copyWith(
              color: AppColors.secondaryText,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 20),
          // Stats Row
          _StatsRow(user: currentUser),
          const SizedBox(height: 16),
          // Joined / Location chip row
          Row(
            children: [
              const Icon(Icons.location_on_outlined,
                  size: 14, color: AppColors.secondaryText),
              const SizedBox(width: 4),
              Text('Helsinki · Bergen', style: AppTextStyles.captionMuted),
              const SizedBox(width: 16),
              const Icon(Icons.calendar_today_outlined,
                  size: 13, color: AppColors.secondaryText),
              const SizedBox(width: 4),
              Text('Joined September 2021',
                  style: AppTextStyles.captionMuted),
            ],
          ),
        ],
      ),
    );
  }
}

// ─── Stats Row ─────────────────────────────

class _StatsRow extends StatelessWidget {
  final MockUser user;

  const _StatsRow({required this.user});

  String _fmt(int n) {
    if (n >= 1000) return '${(n / 1000).toStringAsFixed(1)}k';
    return n.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _Stat(value: _fmt(user.posts), label: 'Posts'),
        const SizedBox(width: 28),
        _Stat(value: _fmt(user.followers), label: 'Followers'),
        const SizedBox(width: 28),
        _Stat(value: _fmt(user.following), label: 'Following'),
      ],
    );
  }
}

class _Stat extends StatelessWidget {
  final String value;
  final String label;

  const _Stat({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(value, style: AppTextStyles.headerSmall),
          const SizedBox(height: 1),
          Text(label, style: AppTextStyles.captionMuted),
        ],
      ),
    );
  }
}
