import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:zync/src/core/theme/app_colors.dart';
import 'package:zync/src/core/theme/app_typography.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: CustomScrollView(
        slivers: [
          // Premium Header
          SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.fromLTRB(24, 60, 24, 32),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.primary.withOpacity(0.2), Colors.transparent],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Welcome Back,', 
                            style: AppTypography.bodyMedium.copyWith(color: AppColors.textSecondaryDark)),
                          Text('Pasindu', 
                            style: AppTypography.h1.copyWith(color: AppColors.textPrimaryDark)),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.primary, width: 2),
                        ),
                        child: const CircleAvatar(
                          radius: 24,
                          backgroundColor: AppColors.surfaceDark,
                          child: Icon(Icons.person, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ).animate().fadeIn(duration: 800.ms).slideY(begin: -0.2),
          ),

          // Room Selector
          SliverToBoxAdapter(
            child: SizedBox(
              height: 50,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 24),
                 children: [
                  _buildRoomChip('All Devices', true).animate(delay: 0.ms).fadeIn().slideX(begin: 0.2),
                  _buildRoomChip('Living Room', false).animate(delay: 100.ms).fadeIn().slideX(begin: 0.2),
                  _buildRoomChip('Bedroom', false).animate(delay: 200.ms).fadeIn().slideX(begin: 0.2),
                  _buildRoomChip('Kitchen', false).animate(delay: 300.ms).fadeIn().slideX(begin: 0.2),
                ],
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 32)),

          // Device Grid
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 0.9,
              ),
              delegate: SliverChildListDelegate(
                [
                  _buildDeviceCard('Main Lights', 'Living Room', Icons.lightbulb_outline, true).animate(delay: 0.ms).fadeIn().scale(begin: const Offset(0.8, 0.8)),
                  _buildDeviceCard('AC Unit', 'Bedroom', Icons.ac_unit, false).animate(delay: 150.ms).fadeIn().scale(begin: const Offset(0.8, 0.8)),
                  _buildDeviceCard('Smart Plug', 'Kitchen', Icons.power, true).animate(delay: 300.ms).fadeIn().scale(begin: const Offset(0.8, 0.8)),
                  _buildDeviceCard('Security Cam', 'Entrance', Icons.videocam_outlined, false).animate(delay: 450.ms).fadeIn().scale(begin: const Offset(0.8, 0.8)),
                ],
              ),
            ),
          ),
          
          const SliverToBoxAdapter(child: SizedBox(height: 40)),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        backgroundColor: AppColors.primary,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text('Add Device', style: TextStyle(color: Colors.white)),
      ).animate().scale(delay: 1.seconds),
    );
  }

  Widget _buildRoomChip(String label, bool isSelected) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.primary : AppColors.surfaceDark,
        borderRadius: BorderRadius.circular(25),
        boxShadow: isSelected ? [
          BoxShadow(color: AppColors.primary.withOpacity(0.4), blurRadius: 12, offset: const Offset(0, 4))
        ] : null,
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isSelected ? Colors.white : AppColors.textSecondaryDark,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildDeviceCard(String name, String room, IconData icon, bool isOn) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surfaceDark,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: isOn ? AppColors.primary.withOpacity(0.5) : Colors.transparent),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isOn ? AppColors.primary : AppColors.cardDark,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(icon, color: Colors.white),
              ),
              Switch.adaptive(
                value: isOn,
                onChanged: (_) {},
                activeColor: AppColors.primary,
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name, style: AppTypography.bodyLarge.copyWith(color: AppColors.textPrimaryDark)),
              Text(room, style: AppTypography.label.copyWith(color: AppColors.textSecondaryDark)),
            ],
          ),
        ],
      ),
    );
  }
}
