import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sheildx/features/home/presentation/providers/home_providers.dart';

class CustomBottomNavBar extends ConsumerWidget {
  const CustomBottomNavBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentRoute = ModalRoute.of(context)?.settings.name ?? '/';
    return ClipRRect(
      borderRadius: BorderRadius.circular(50),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          height: 80,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.1),
            borderRadius: BorderRadius.circular(50),
            border: Border.all(color: Colors.white.withOpacity(0.1)),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              NavBarIcon(
                icon: Icons.home_rounded,
                index: 0,
                isSelected: currentRoute == '/',
                hasActiveBg: true,
              ),
              NavBarIcon(
                icon: Icons.search_rounded,
                index: 1,
                isSelected: currentRoute == '/search',
                hasActiveBg: true,
              ),
              const AddButton(),
              NavBarIcon(
                icon: Icons.notifications_rounded,
                index: 2,
                isSelected: ref.watch(currentTabProvider) == 2,
                hasDot: true,
              ),
              ProfileIcon(
                imagePath: 'assets/images/avatar_1.png',
                index: 3,
                isSelected: ref.watch(currentTabProvider) == 3,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class NavBarIcon extends ConsumerWidget {
  final IconData icon;
  final int index;
  final bool isSelected;
  final bool hasActiveBg;
  final bool hasDot;

  const NavBarIcon({
    super.key,
    required this.icon,
    required this.index,
    required this.isSelected,
    this.hasActiveBg = false,
    this.hasDot = false,
  });
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return GestureDetector(
      onTap: () {
        final targetRoute = index == 1 ? '/search' : '/';
        Navigator.pushReplacementNamed(context, targetRoute);
        ref.read(currentTabProvider.notifier).state = index;
      },
      child: Stack(
        alignment: Alignment.center,
        children: [
          if (hasActiveBg && isSelected)
            Container(
              height: 45,
              width: 45,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
            ),
          Icon(
            icon,
            color: (hasActiveBg && isSelected) ? Colors.deepPurple : Colors.white,
            size: 28,
          ),
          if (hasDot)
            Positioned(
              right: 2,
              top: 2,
              child: Container(
                height: 8,
                width: 8,
                decoration: const BoxDecoration(
                  color: Colors.redAccent,
                  shape: BoxShape.circle,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class AddButton extends StatelessWidget {
  const AddButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      width: 60,
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: const Icon(Icons.add, color: Colors.black, size: 30),
    );
  }
}

class ProfileIcon extends ConsumerWidget {
  final String imagePath;
  final int index;
  final bool isSelected;

  const ProfileIcon({
    super.key,
    required this.imagePath,
    required this.index,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return GestureDetector(
      onTap: () => ref.read(currentTabProvider.notifier).state = index,
      child: Container(
        padding: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: isSelected ? Border.all(color: Colors.white, width: 2) : null,
        ),
        child: CircleAvatar(
          radius: 18,
          backgroundImage: AssetImage(imagePath),
        ),
      ),
    );
  }
}
