import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../theme/app_theme.dart';

/// ─────────────────────────────────────────
/// EXPLORE SCREEN
/// Top search bar + 3-column SliverGrid
/// with picsum.photos network images.
/// ─────────────────────────────────────────

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final _searchController = TextEditingController();
  bool _isSearching = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // ── Sticky Header ──
          SliverAppBar(
            pinned: true,
            backgroundColor: AppColors.scaffoldBackground,
            elevation: 0,
            scrolledUnderElevation: 0,
            expandedHeight: 0,
            title: const Text('Explore', style: AppTextStyles.appBarTitle),
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(68),
              child: Column(
                children: [
                  const Divider(height: 1),
                  Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    child: _SearchBar(
                      controller: _searchController,
                      onFocusChange: (focused) =>
                          setState(() => _isSearching = focused),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── Section Label ──
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 10),
              child: Text(
                _isSearching ? 'TRENDING TAGS' : 'RECENT MOMENTS',
                style: AppTextStyles.captionMuted.copyWith(
                  letterSpacing: 1.2,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),

          // ── Grid ──
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  return _GridTile(imageUrl: exploreImageUrls[index]);
                },
                childCount: exploreImageUrls.length,
              ),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 2,
                mainAxisSpacing: 2,
                childAspectRatio: 1.0,
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 80)),
        ],
      ),
    );
  }
}

// ─── Search Bar ────────────────────────────

class _SearchBar extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<bool> onFocusChange;

  const _SearchBar({
    required this.controller,
    required this.onFocusChange,
  });

  @override
  Widget build(BuildContext context) {
    return Focus(
      onFocusChange: onFocusChange,
      child: TextField(
        controller: controller,
        style: AppTextStyles.bodyBase.copyWith(fontSize: 15),
        decoration: InputDecoration(
          filled: true,
          fillColor: AppColors.searchBar,
          hintText: 'Search people, tags, moments...',
          hintStyle:
              AppTextStyles.bodyBase.copyWith(fontSize: 15, color: AppColors.secondaryText),
          prefixIcon: const Padding(
            padding: EdgeInsets.only(left: 14, right: 10),
            child: Icon(
              Icons.search_rounded,
              color: AppColors.secondaryText,
              size: 20,
            ),
          ),
          prefixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.accent, width: 1.5),
          ),
          contentPadding: const EdgeInsets.symmetric(vertical: 12),
        ),
      ),
    );
  }
}

// ─── Grid Tile ─────────────────────────────

class _GridTile extends StatelessWidget {
  final String imageUrl;

  const _GridTile({required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Image.network(
        imageUrl,
        fit: BoxFit.cover,
        loadingBuilder: (_, child, progress) {
          if (progress == null) return child;
          return Container(color: AppColors.divider);
        },
        errorBuilder: (_, __, ___) => Container(
          color: AppColors.divider,
          child: const Center(
            child: Icon(Icons.image_outlined,
                color: AppColors.secondaryText, size: 20),
          ),
        ),
      ),
    );
  }
}
