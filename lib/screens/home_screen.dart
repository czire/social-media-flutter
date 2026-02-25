import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../theme/app_theme.dart';
import '../widgets/post_tiles.dart';

/// ─────────────────────────────────────────
/// HOME SCREEN
/// DefaultTabController with "Thoughts" and
/// "Moments" tabs + Compose FAB.
/// ─────────────────────────────────────────

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: AppColors.scaffoldBackground,
        appBar: _HomeAppBar(),
        body: const TabBarView(
          physics: BouncingScrollPhysics(),
          children: [
            _ThoughtsFeed(),
            _MomentsFeed(),
          ],
        ),
        floatingActionButton: _ComposeFAB(),
      ),
    );
  }
}

// ─── App Bar ───────────────────────────────

class _HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 48);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.scaffoldBackground,
      title: const Text('The Nordic Stream', style: AppTextStyles.appBarTitle),
      actions: [
        IconButton(
          icon: const Icon(Icons.notifications_none_rounded, size: 24),
          onPressed: () {},
        ),
        const SizedBox(width: 4),
      ],
      bottom: const PreferredSize(
        preferredSize: Size.fromHeight(48),
        child: Column(
          children: [
            Divider(height: 1),
            TabBar(
              tabs: [
                Tab(text: 'THOUGHTS'),
                Tab(text: 'MOMENTS'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Thoughts Feed ─────────────────────────

class _ThoughtsFeed extends StatelessWidget {
  const _ThoughtsFeed();

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.only(bottom: 100),
      itemCount: thoughtsPosts.length,
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemBuilder: (_, i) => TextPostTile(post: thoughtsPosts[i]),
    );
  }
}

// ─── Moments Feed ──────────────────────────

class _MomentsFeed extends StatelessWidget {
  const _MomentsFeed();

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.only(bottom: 100),
      itemCount: momentsPosts.length,
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemBuilder: (_, i) => ImagePostTile(post: momentsPosts[i]),
    );
  }
}

// ─── Compose FAB ───────────────────────────

class _ComposeFAB extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.small(
      onPressed: () => _showComposeSheet(context),
      backgroundColor: AppColors.accent,
      child: const Icon(Icons.edit_outlined, size: 18, color: AppColors.white),
    );
  }

  void _showComposeSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const _ComposeSheet(),
    );
  }
}

// ─── Compose Bottom Sheet ──────────────────

class _ComposeSheet extends StatefulWidget {
  const _ComposeSheet();

  @override
  State<_ComposeSheet> createState() => _ComposeSheetState();
}

class _ComposeSheetState extends State<_ComposeSheet> {
  final _controller = TextEditingController();
  int _charCount = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.of(context).viewInsets.bottom;

    return Container(
      margin: EdgeInsets.only(bottom: bottom),
      decoration: const BoxDecoration(
        color: AppColors.scaffoldBackground,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Handle
          Center(
            child: Container(
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.divider,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              const CircleAvatar(
                radius: 18,
                backgroundImage:
                    NetworkImage('https://picsum.photos/seed/ingrid/400/400'),
                backgroundColor: AppColors.divider,
              ),
              const SizedBox(width: 14),
              const Expanded(
                child: Text(
                  'What are you thinking?',
                  style: AppTextStyles.appBarTitle,
                ),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context),
                style: TextButton.styleFrom(
                  backgroundColor: AppColors.accent,
                  foregroundColor: AppColors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                ),
                child: const Text(
                  'Post',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.3,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _controller,
            maxLines: 6,
            minLines: 3,
            autofocus: true,
            maxLength: 500,
            onChanged: (v) => setState(() => _charCount = v.length),
            style: AppTextStyles.bodyBase,
            decoration: InputDecoration(
              hintText:
                  'A thought, a moment, a small observation worth sharing...',
              hintStyle: AppTextStyles.bodyBase
                  .copyWith(color: AppColors.secondaryText),
              border: InputBorder.none,
              counterText: '',
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  IconButton(
                    icon: const Icon(
                      Icons.image_outlined,
                      color: AppColors.accent,
                      size: 22,
                    ),
                    onPressed: () {},
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                  const SizedBox(width: 16),
                  IconButton(
                    icon: const Icon(
                      Icons.location_on_outlined,
                      color: AppColors.secondaryText,
                      size: 22,
                    ),
                    onPressed: () {},
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                ],
              ),
              Text(
                '${500 - _charCount}',
                style: AppTextStyles.captionMuted,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
