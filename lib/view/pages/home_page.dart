import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../controllers/auth_controller.dart';
import '../../controllers/home_controller.dart';
import '../../data/models/home_content_model.dart';
import '../../navigation/nav_routes.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_typography.dart';
import '../components/konark_chakra_painter.dart';
import '../components/language_toggle_chip.dart';
import '../components/odisha_emblem_badge.dart';
import '../components/primary_button.dart';

/// Main mobile Home Page covering Public Access, Registered Services, Directory, Events & AI Assistant.
class HomePage extends GetView<HomeController> {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: Column(
        children: [
          _buildTopHeader(),
          const OdishaBorderStrip(height: 6),
          Expanded(
            child: Obx(
              () => IndexedStack(
                index: controller.currentTabIndex.value,
                children: [
                  _buildHomeTab(),
                  _buildDirectoryTab(),
                  _buildEventsTab(),
                  _buildProfileTab(),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: Obx(
        () => controller.currentTabIndex.value == 0
            ? FloatingActionButton.extended(
                onPressed: controller.openAiAssistant,
                backgroundColor: AppColors.primaryCrimson,
                foregroundColor: AppColors.textOnDark,
                icon: Icon(Icons.auto_awesome_rounded, size: 19.r),
                label: Text(
                  'ai_assistant_label'.tr,
                  style: TextStyle(
                    fontSize: 12.5.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              )
            : const SizedBox.shrink(),
      ),
      bottomNavigationBar: Obx(
        () => NavigationBar(
          selectedIndex: controller.currentTabIndex.value,
          onDestinationSelected: controller.changeTab,
          backgroundColor: AppColors.cardSurface,
          indicatorColor: AppColors.saffronOrange.withValues(alpha: 0.16),
          destinations: [
            NavigationDestination(
              icon: const Icon(Icons.home_outlined),
              selectedIcon: const Icon(
                Icons.home_rounded,
                color: AppColors.primaryCrimson,
              ),
              label: 'home_tab'.tr,
            ),
            NavigationDestination(
              icon: const Icon(Icons.public_outlined),
              selectedIcon: const Icon(
                Icons.public_rounded,
                color: AppColors.primaryCrimson,
              ),
              label: 'directory_tab'.tr,
            ),
            NavigationDestination(
              icon: const Icon(Icons.event_outlined),
              selectedIcon: const Icon(
                Icons.event_rounded,
                color: AppColors.primaryCrimson,
              ),
              label: 'events_tab'.tr,
            ),
            NavigationDestination(
              icon: const Icon(Icons.person_outline_rounded),
              selectedIcon: const Icon(
                Icons.person_rounded,
                color: AppColors.primaryCrimson,
              ),
              label: 'profile_tab'.tr,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopHeader() {
    return Container(
      color: AppColors.cardSurface,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
          child: Row(
            children: [
              const OdishaEmblemBadge(size: 36, darkBackground: false),
              SizedBox(width: 10.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'dashboard_title'.tr,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w800,
                        color: AppColors.primaryMaroon,
                        height: 1.1,
                      ),
                    ),
                    Text(
                      'app_name_odia'.tr,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 10.5.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.saffronOrange,
                      ),
                    ),
                  ],
                ),
              ),
              const LanguageToggleChip(onDarkBackground: false),
              SizedBox(width: 6.w),
              Obx(
                () => Stack(
                  children: [
                    IconButton(
                      onPressed: controller.openNotifications,
                      icon: Icon(
                        Icons.notifications_none_rounded,
                        size: 23.r,
                        color: AppColors.primaryMaroon,
                      ),
                    ),
                    if (controller.unreadNotifications.value > 0)
                      Positioned(
                        right: 10,
                        top: 10,
                        child: Container(
                          width: 8.r,
                          height: 8.r,
                          decoration: const BoxDecoration(
                            color: AppColors.saffronOrange,
                            shape: BoxShape.circle,
                          ),
                        ),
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

  Widget _buildHomeTab() {
    final authController = Get.find<AuthController>();

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 88.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Hero Welcome Banner
          Obx(() {
            final isGuest = controller.isGuestMode.value;
            final user = authController.currentUser.value;
            return Container(
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: AppColors.heritageHeaderGradient,
                borderRadius: BorderRadius.circular(18.r),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primaryMaroonDark.withValues(alpha: 0.16),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(18.r),
                child: Stack(
                  children: [
                    Positioned(
                      right: -35.w,
                      bottom: -35.h,
                      child: CustomPaint(
                        size: Size(155.r, 155.r),
                        painter: const KonarkChakraPainter(
                          color: Colors.white,
                          opacity: 0.10,
                          strokeWidth: 1.4,
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(18.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 10.w,
                              vertical: 4.h,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.saffronOrange,
                              borderRadius: BorderRadius.circular(50.r),
                            ),
                            child: Text(
                              isGuest
                                  ? 'guest_mode_badge'.tr
                                  : 'member_mode_badge'.tr,
                              style: TextStyle(
                                fontSize: 10.5.sp,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textOnDark,
                              ),
                            ),
                          ),
                          SizedBox(height: 10.h),
                          Text(
                            isGuest
                                ? 'home_hero_guest'.tr
                                : 'Welcome, ${user?.name ?? 'Member'}',
                            style: TextStyle(
                              fontSize: 20.sp,
                              fontWeight: FontWeight.w800,
                              color: AppColors.textOnDark,
                              height: 1.2,
                            ),
                          ),
                          SizedBox(height: 5.h),
                          Text(
                            isGuest
                                ? 'home_hero_sub_guest'.tr
                                : '${user?.role.displayName ?? ''} • ${user?.email ?? ''}',
                            style: TextStyle(
                              fontSize: 12.5.sp,
                              color: AppColors.textOnDarkMuted,
                              height: 1.4,
                            ),
                          ),
                          SizedBox(height: 14.h),
                          if (isGuest)
                            Row(
                              children: [
                                ElevatedButton(
                                  onPressed: () => NavRoutes.toSignup(),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.cardSurface,
                                    foregroundColor: AppColors.primaryMaroon,
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 16.w,
                                      vertical: 8.h,
                                    ),
                                  ),
                                  child: Text(
                                    'register_here'.tr,
                                    style: TextStyle(
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                SizedBox(width: 10.w),
                                TextButton(
                                  onPressed: () => NavRoutes.offAllToLogin(),
                                  child: Text(
                                    'sign_in_prompt'.tr,
                                    style: TextStyle(
                                      fontSize: 12.5.sp,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.textOnDark,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),

          SizedBox(height: 22.h),
          _sectionTitle('quick_services'.tr),
          SizedBox(height: 12.h),

          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 10.h,
            crossAxisSpacing: 10.w,
            childAspectRatio: 1.45,
            children: [
              _QuickServiceTile(
                icon: Icons.location_on_outlined,
                title: 'Nearby Services',
                subtitle: 'Odisha Bhavans & local help',
                onTap: () => controller.openModulePreview(
                  'GPS-Enabled Nearby Services',
                  'Discover Odisha Bhavans, hospitals, police stations, Odia restaurants, and handloom stores near you.',
                ),
              ),
              _QuickServiceTile(
                icon: Icons.work_outline_rounded,
                title: 'OGPN Network',
                subtitle: 'Global Odia Professionals',
                onTap: () => controller.openModulePreview(
                  'Odia Global Professional Network',
                  'Connect with Odia professionals, mentors, startups, and career opportunities worldwide.',
                ),
              ),
              _QuickServiceTile(
                icon: Icons.groups_outlined,
                title: 'OdiaConnect',
                subtitle: 'Culture, feed & communities',
                onTap: () => controller.openModulePreview(
                  'OdiaConnect Social Network',
                  'Share cultural moments, join regional Odia chapters, and celebrate heritage together.',
                ),
              ),
              _QuickServiceTile(
                icon: Icons.support_agent_rounded,
                title: 'Grievances',
                subtitle: 'Contact Centre & tracking',
                onTap: () => controller.openModulePreview(
                  'Contact Centre & Grievances',
                  'Submit queries or track grievance tickets registered with the Directorate of Odisha Paribar.',
                ),
              ),
            ],
          ),

          SizedBox(height: 22.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _sectionTitle('upcoming_events'.tr),
              TextButton(
                onPressed: () => controller.changeTab(2),
                child: Text(
                  'see_all'.tr,
                  style: TextStyle(
                    fontSize: 12.5.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.saffronOrange,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),

          SizedBox(
            height: 148.h,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: controller.upcomingEvents.length,
              separatorBuilder: (_, _) => SizedBox(width: 12.w),
              itemBuilder: (_, index) {
                final event = controller.upcomingEvents[index];
                return _EventCarouselCard(
                  event: event,
                  onTap: () => controller.openModulePreview(
                    event.title,
                    '${event.odiaTitle}\n${event.dateLabel} • ${event.location}',
                  ),
                );
              },
            ),
          ),

          SizedBox(height: 22.h),
          _sectionTitle('latest_news'.tr),
          SizedBox(height: 10.h),

          ...controller.latestNews.map(
            (news) => Padding(
              padding: EdgeInsets.only(bottom: 10.h),
              child: _NewsCard(
                news: news,
                onTap: () => controller.openModulePreview(
                  news.title,
                  '${news.publishedDate}\n\n${news.summary}',
                ),
              ),
            ),
          ),

          SizedBox(height: 14.h),
          _sectionTitle('explore_heritage'.tr),
          SizedBox(height: 10.h),
          Wrap(
            spacing: 8.w,
            runSpacing: 8.h,
            children: const [
              _HeritageChip(label: 'Konark Sun Temple'),
              _HeritageChip(label: 'Pattachitra Art'),
              _HeritageChip(label: 'Odissi Classical'),
              _HeritageChip(label: 'Sambalpuri Weaves'),
              _HeritageChip(label: 'Jagannath Culture'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDirectoryTab() {
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle('Global Odia Directory'),
          SizedBox(height: 10.h),
          TextField(
            onChanged: controller.updateDirectorySearch,
            decoration: InputDecoration(
              hintText: 'Search associations, temple trusts, cities...',
              prefixIcon: const Icon(
                Icons.search_rounded,
                color: AppColors.textMuted,
              ),
              filled: true,
              fillColor: AppColors.cardSurface,
            ),
          ),
          SizedBox(height: 14.h),
          Expanded(
            child: Obx(() {
              final items = controller.filteredDirectoryOrgs;
              if (items.isEmpty) {
                return Center(
                  child: Text(
                    'No matching organisations found.',
                    style: AppTypography.bodyMedium,
                  ),
                );
              }
              return ListView.separated(
                itemCount: items.length,
                separatorBuilder: (_, _) => SizedBox(height: 10.h),
                itemBuilder: (_, index) {
                  final org = items[index];
                  return Container(
                    padding: EdgeInsets.all(14.w),
                    decoration: BoxDecoration(
                      color: AppColors.cardSurface,
                      borderRadius: BorderRadius.circular(14.r),
                      border: Border.all(
                        color: AppColors.warmBorder.withValues(alpha: 0.7),
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(10.r),
                          decoration: BoxDecoration(
                            color: AppColors.creamSurface,
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          child: Icon(
                            Icons.account_balance_outlined,
                            color: AppColors.primaryCrimson,
                            size: 20.r,
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(org.name, style: AppTypography.labelBold),
                              SizedBox(height: 2.h),
                              Text(
                                '${org.type} • ${org.location}',
                                style: AppTypography.caption,
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 8.w,
                            vertical: 4.h,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.softTintSurface,
                            borderRadius: BorderRadius.circular(20.r),
                            border: Border.all(color: AppColors.warmBorder),
                          ),
                          child: Text(
                            org.membersCount,
                            style: TextStyle(
                              fontSize: 10.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primaryMaroon,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildEventsTab() {
    return ListView.separated(
      padding: EdgeInsets.all(16.w),
      itemCount: controller.upcomingEvents.length,
      separatorBuilder: (_, _) => SizedBox(height: 12.h),
      itemBuilder: (_, index) {
        final event = controller.upcomingEvents[index];
        return Container(
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: AppColors.cardSurface,
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(
              color: AppColors.warmBorder.withValues(alpha: 0.75),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.w,
                      vertical: 4.h,
                    ),
                    decoration: BoxDecoration(
                      gradient: AppColors.rolePillGradient,
                      borderRadius: BorderRadius.circular(50.r),
                    ),
                    child: Text(
                      event.category,
                      style: TextStyle(
                        fontSize: 10.5.sp,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textOnDark,
                      ),
                    ),
                  ),
                  Text(event.dateLabel, style: AppTypography.caption),
                ],
              ),
              SizedBox(height: 10.h),
              Text(event.title, style: AppTypography.headingMedium),
              SizedBox(height: 2.h),
              Text(
                event.odiaTitle,
                style: TextStyle(
                  fontSize: 12.5.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.saffronOrange,
                ),
              ),
              SizedBox(height: 8.h),
              Row(
                children: [
                  Icon(
                    Icons.location_on_outlined,
                    size: 15.r,
                    color: AppColors.textSecondary,
                  ),
                  SizedBox(width: 4.w),
                  Expanded(
                    child: Text(
                      event.location,
                      style: AppTypography.bodyMedium,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildProfileTab() {
    final authController = Get.find<AuthController>();

    return SingleChildScrollView(
      padding: EdgeInsets.all(20.w),
      child: Obx(() {
        final isGuest = controller.isGuestMode.value;
        final user = authController.currentUser.value;

        return Container(
          width: double.infinity,
          padding: EdgeInsets.all(20.w),
          decoration: BoxDecoration(
            color: AppColors.cardSurface,
            borderRadius: BorderRadius.circular(18.r),
            border: Border.all(
              color: AppColors.warmBorder.withValues(alpha: 0.75),
            ),
          ),
          child: Column(
            children: [
              const OdishaEmblemBadge(size: 64, darkBackground: false),
              SizedBox(height: 14.h),
              Text(
                isGuest ? 'Public Visitor' : (user?.name ?? 'Member'),
                style: AppTypography.headingLarge,
              ),
              SizedBox(height: 4.h),
              Text(
                isGuest
                    ? 'Sign in or register to unlock profile, media upload, and personalised diaspora services.'
                    : '${user?.role.displayName ?? ''} • ${user?.email ?? ''}',
                textAlign: TextAlign.center,
                style: AppTypography.bodyMedium,
              ),
              SizedBox(height: 22.h),
              if (isGuest) ...[
                PrimaryButton(
                  label: 'sign_in'.tr,
                  onPressed: () => NavRoutes.offAllToLogin(),
                ),
                SizedBox(height: 10.h),
                TextButton(
                  onPressed: () => NavRoutes.toSignup(),
                  child: Text(
                    'register_here'.tr,
                    style: TextStyle(
                      fontSize: 13.5.sp,
                      fontWeight: FontWeight.w700,
                      color: AppColors.saffronOrange,
                    ),
                  ),
                ),
              ] else
                PrimaryButton(
                  label: 'sign_out'.tr,
                  trailingIcon: Icons.logout_rounded,
                  onPressed: authController.logout,
                ),
            ],
          ),
        );
      }),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 16.5.sp,
        fontWeight: FontWeight.w800,
        color: AppColors.primaryMaroon,
      ),
    );
  }
}

class _QuickServiceTile extends StatelessWidget {
  const _QuickServiceTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14.r),
      child: Container(
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          color: AppColors.cardSurface,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(
            color: AppColors.warmBorder.withValues(alpha: 0.7),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(7.r),
              decoration: BoxDecoration(
                color: AppColors.softTintSurface,
                borderRadius: BorderRadius.circular(9.r),
              ),
              child: Icon(
                icon,
                color: AppColors.saffronOrange,
                size: 20.r,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              title,
              style: AppTypography.labelBold,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: 2.h),
            Text(
              subtitle,
              style: AppTypography.caption,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

class _EventCarouselCard extends StatelessWidget {
  const _EventCarouselCard({
    required this.event,
    required this.onTap,
  });

  final PortalEventItem event;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 245.w,
        padding: EdgeInsets.all(14.w),
        decoration: BoxDecoration(
          color: AppColors.cardSurface,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: AppColors.warmBorder.withValues(alpha: 0.75),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 9.w, vertical: 3.h),
              decoration: BoxDecoration(
                color: AppColors.creamSurface,
                borderRadius: BorderRadius.circular(50.r),
              ),
              child: Text(
                event.category,
                style: TextStyle(
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primaryCrimson,
                ),
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              event.title,
              style: AppTypography.labelBold.copyWith(fontSize: 14.sp),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            Text(
              event.odiaTitle,
              style: TextStyle(
                fontSize: 11.5.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.saffronOrange,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const Spacer(),
            Text(
              '${event.dateLabel}\n${event.location}',
              style: AppTypography.caption,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

class _NewsCard extends StatelessWidget {
  const _NewsCard({
    required this.news,
    required this.onTap,
  });

  final PortalNewsItem news;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14.r),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(14.w),
        decoration: BoxDecoration(
          color: AppColors.cardSurface,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(
            color: AppColors.warmBorder.withValues(alpha: 0.7),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  news.category.toUpperCase(),
                  style: TextStyle(
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.saffronOrange,
                    letterSpacing: 0.6,
                  ),
                ),
                Text(news.publishedDate, style: AppTypography.caption),
              ],
            ),
            SizedBox(height: 5.h),
            Text(news.title, style: AppTypography.labelBold),
            SizedBox(height: 3.h),
            Text(
              news.summary,
              style: AppTypography.caption,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

class _HeritageChip extends StatelessWidget {
  const _HeritageChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 7.h),
      decoration: BoxDecoration(
        color: AppColors.cardSurface,
        borderRadius: BorderRadius.circular(50.r),
        border: Border.all(color: AppColors.warmBorder),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11.5.sp,
          fontWeight: FontWeight.w600,
          color: AppColors.primaryMaroon,
        ),
      ),
    );
  }
}
