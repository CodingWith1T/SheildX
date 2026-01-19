import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sheildx/core/theme/app_colors.dart';
import 'package:sheildx/shared/widgets/custom_bottom_nav_bar.dart';
import '../providers/home_providers.dart';
import 'package:sheildx/features/search/presentation/widgets/video_card.dart';
import 'package:sheildx/features/search/presentation/screens/video_detail_screen.dart';
import 'package:sheildx/features/home/presentation/screens/collection_screen.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final videoState = ref.watch(homeVideosProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(20, 60, 20, 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'PRIVATE COLLECTION',
                            style: TextStyle(
                              color: AppColors.textGrey,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.2,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'For You',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 40,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () => _showCategoryModal(context, ref),
                            child: const _CircularButton(icon: Icons.category_outlined),
                          ),
                          SizedBox(width: 10),
                          GestureDetector(
                            onTap: () => _showCategoryModal(context, ref),
                            child: const _CircularButton(icon: Icons.person_outline),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SliverPersistentHeader(
                pinned: true,
                delegate: _CategoryHeaderDelegate(),
              ),
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 22),
                sliver: videoState.when(
                  data: (videos) {
                    if (videos.isEmpty) {
                      return const SliverToBoxAdapter(
                        child: Center(
                          child: Text(
                            'No videos found',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      );
                    }
                    return SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final video = videos[index];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 20),
                            child: _HomeVideoCard(
                              video: video,
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => CollectionScreen(
                                      title: 'For You',
                                      videos: videos,
                                      initialIndex: index,
                                    ),
                                  ),
                                );
                              },
                            ),
                          );
                        },
                        childCount: videos.length,
                      ),
                    );
                  },
                  loading: () => const SliverToBoxAdapter(
                    child: SizedBox(
                      height: 400,
                      child: Center(
                        child: CircularProgressIndicator(color: Colors.white),
                      ),
                    ),
                  ),
                  error: (error, stack) => SliverToBoxAdapter(
                    child: Center(
                      child: Text(
                        'Error: $error',
                        style: const TextStyle(color: Colors.red),
                      ),
                    ),
                  ),
                ),
              ),
              const SliverToBoxAdapter(
                child: SizedBox(height: 100), // Space for nav bar
              ),
            ],
          ),
          const Positioned(
            left: 20,
            right: 20,
            bottom: 30,
            child: CustomBottomNavBar(),
          ),
        ],
      ),
    );
  }

  void _showCategoryModal(BuildContext context, WidgetRef ref) {
    final Map<String, List<String>> categoryGroups = {
      'Popular': [
        '18 Year Old', 'Desi', 'Mom', 'Russian', 'American', 'MILF', 
        'Homemade', 'Big Ass', 'Village', 'First Time', 'Big Cock'
      ],
      'Production': [
        '3D', 'Amateur', 'Behind the Scenes', 'Caption', 'Cartoon', 
        'Celebrity', 'Close-up', 'Compilation', 'Erotica', 'Funny', 'Gonzo', 'Hentai'
      ],
      'Actions': [
        '69', 'Anal', 'Anal Masturbation', 'Ass Licking', 'Ass to Mouth', 
        'Blowbang', 'Blowjob', 'Brutal Sex', 'Bukkake', 'Cowgirl', 
        'Creampie', 'Cum Swallowing'
      ],
      'Age': [
        'Babe', 'Cougar', 'GILF', 'Granny', 'Mature', 'Old & Young', 'Old man', 'Teen'
      ],
      'Ethnicity': [
        'African', 'Arab', 'Asian', 'Black', 'European', 
        'Jewish', 'Latina', 'Mzansi'
      ],
      'Body': [
        'Perfect Body', 'Hairy', 'Nipples', 'Fake Tits', 'Big Natural Tits'
      ]
    };

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.85,
        decoration: const BoxDecoration(
          color: Color(0xFF1E1E1E), // Dark theme
          borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
        ),
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  color: Colors.grey[700],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const Center(
              child: Text(
                'Select Category',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 25),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: categoryGroups.entries.map((entry) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 25),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            entry.key,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 10,
                            runSpacing: 10,
                            children: entry.value.map((category) {
                              return Consumer(
                                builder: (context, ref, child) {
                                  final selected = ref.watch(selectedCategoryProvider) == category;
                                  return GestureDetector(
                                    onTap: () {
                                      ref.read(selectedCategoryProvider.notifier).state = category;
                                      Navigator.pop(context);
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                      decoration: BoxDecoration(
                                        color: selected ? Colors.white : Colors.transparent,
                                        borderRadius: BorderRadius.circular(8), // Boxy rounded look like reference
                                        border: Border.all(
                                          color: selected ? Colors.white : Colors.white24,
                                          width: 1,
                                        ),
                                      ),
                                      child: Text(
                                        category,
                                        style: TextStyle(
                                          color: selected ? Colors.black : Colors.white70,
                                          fontSize: 13,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ... (_CategoryHeaderDelegate and CategoryChip remain the same) ...

class _HomeVideoCard extends StatelessWidget {
  final dynamic video; // SearchResultModel
  final VoidCallback onTap;

  const _HomeVideoCard({
    required this.video,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 400,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(40),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(40),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Thumbnail
              Image.network(
                video.thumbnail,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: const Color(0xFF2C2C2E),
                    child: const Center(
                      child: Icon(Icons.broken_image, color: Colors.white24, size: 50),
                    ),
                  );
                },
              ),
              
              // Gradient Overlay
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withOpacity(0.2),
                      Colors.black.withOpacity(0.8),
                    ],
                    stops: const [0.6, 0.8, 1.0],
                  ),
                ),
              ),

              // Content
              Positioned(
                left: 20,
                right: 20,
                bottom: 20,
                child: Row(
                  children: [
                    // Avatar (Placeholder for now)
                    const CircleAvatar(
                      radius: 20,
                      backgroundColor: Colors.white24,
                      child: Icon(Icons.person, color: Colors.white, size: 20),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            video.title,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Text(
                                video.duration,
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(width: 10),
                              const Icon(Icons.remove_red_eye, color: Colors.white70, size: 14),
                              const SizedBox(width: 4),
                              Text(
                                video.views,
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    // Play Button Circle
                    Container(
                      width: 40,
                      height: 40,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.play_arrow, color: Colors.black),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


class _CategoryHeaderDelegate extends SliverPersistentHeaderDelegate {
  const _CategoryHeaderDelegate();

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      color: AppColors.background,
      height: 60,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        children: const [
          CategoryChip(label: 'Milf'),
          CategoryChip(label: 'Asian'),
          CategoryChip(label: 'Amateur'),
          CategoryChip(label: 'Comatozze'),
          CategoryChip(label: 'Russian'),
          CategoryChip(label: 'Mommy'),
          CategoryChip(label: 'Skinny'),
          CategoryChip(label: 'Family'),
          CategoryChip(label: 'Teen'),
          CategoryChip(label: 'Solo'),
          CategoryChip(label: 'Anal'),
          CategoryChip(label: 'BDSM'),
          CategoryChip(label: 'Fetish'),
        ],
      ),
    );
  }

  @override
  double get maxExtent => 60;

  @override
  double get minExtent => 60;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) => false;
}

class CategoryChip extends ConsumerWidget {
  final String label;
  const CategoryChip({super.key, required this.label});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedCategory = ref.watch(selectedCategoryProvider);
    final isSelected = selectedCategory == label;

    return GestureDetector(
      onTap: () => ref.read(selectedCategoryProvider.notifier).state = label,
      child: Container(
        margin: const EdgeInsets.only(right: 15, top: 10, bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.selectedChip : Colors.transparent,
          borderRadius: BorderRadius.circular(25),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.white : AppColors.textGrey,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }
}







class _CircularButton extends StatelessWidget {
  final IconData icon;
  const _CircularButton({required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      width: 50,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: Colors.white, size: 24),
    );
  }
}
