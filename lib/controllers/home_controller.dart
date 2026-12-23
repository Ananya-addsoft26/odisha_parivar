import 'package:get/get.dart';

import '../data/models/home_content_model.dart';
import '../utils/dialog_service.dart';
import 'auth_controller.dart';

/// Controller managing the Odisha Paribar Home Page tabs, featured feeds, and actions.
class HomeController extends GetxController {
  final RxInt currentTabIndex = 0.obs;
  final RxBool isGuestMode = false.obs;
  final RxInt unreadNotifications = 2.obs;
  final RxString directoryQuery = ''.obs;

  AuthController? get _authController =>
      Get.isRegistered<AuthController>() ? Get.find<AuthController>() : null;

  final List<PortalEventItem> upcomingEvents = const [
    PortalEventItem(
      title: 'Ratha Yatra Cultural Meet',
      odiaTitle: 'ରଥଯାତ୍ରା ସାଂସ୍କୃତିକ ମିଳନ',
      category: 'Festival',
      dateLabel: 'Jul 06 • 06:00 AM',
      location: 'Puri Heritage Corridor',
    ),
    PortalEventItem(
      title: 'Odissi Dance Workshop',
      odiaTitle: 'ଓଡ଼ିଶୀ ନୃତ୍ୟ କର୍ମଶାଳା',
      category: 'Workshop',
      dateLabel: 'Jul 12 • 04:00 PM',
      location: 'Kala Bhavan, Bhubaneswar',
    ),
    PortalEventItem(
      title: 'Global Odia Diaspora Summit',
      odiaTitle: 'ବିଶ୍ୱ ଓଡ଼ିଆ ପ୍ରବାସୀ ସମ୍ମିଳନୀ',
      category: 'Summit',
      dateLabel: 'Aug 18 • 10:00 AM',
      location: 'Bhubaneswar & Live Stream',
    ),
  ];

  final List<PortalNewsItem> latestNews = const [
    PortalNewsItem(
      title: 'Odisha Diaspora Summit Registrations Now Open',
      category: 'Announcement',
      publishedDate: 'Aug 23, 2026',
      summary:
          'Pravasi Odias and global associations can register online through Odisha Paribar.',
    ),
    PortalNewsItem(
      title: 'New NRO Welfare & Diaspora Support Initiative Launched',
      category: 'Welfare',
      publishedDate: 'Aug 20, 2026',
      summary:
          'Centralised helpdesk and GPS-enabled nearby support services available across major hubs.',
    ),
  ];

  final List<DirectoryOrgItem> directoryOrgs = const [
    DirectoryOrgItem(
      name: 'Utkal Samaj Global',
      type: 'Odia Association',
      location: 'Dubai, UAE',
      membersCount: '450+ Members',
    ),
    DirectoryOrgItem(
      name: 'Odisha Society of the Americas',
      type: 'Odia Association',
      location: 'California, USA',
      membersCount: '1,200+ Members',
    ),
    DirectoryOrgItem(
      name: 'Shree Jagannath Temple Trust',
      type: 'Temple Trust',
      location: 'London, UK',
      membersCount: '800+ Devotees',
    ),
    DirectoryOrgItem(
      name: 'Kalinga Cultural Samiti',
      type: 'Cultural Organisation',
      location: 'Mumbai, India',
      membersCount: '320+ Members',
    ),
  ];

  List<DirectoryOrgItem> get filteredDirectoryOrgs {
    final query = directoryQuery.value.trim().toLowerCase();
    if (query.isEmpty) return directoryOrgs;
    return directoryOrgs
        .where(
          (org) =>
              org.name.toLowerCase().contains(query) ||
              org.location.toLowerCase().contains(query) ||
              org.type.toLowerCase().contains(query),
        )
        .toList();
  }

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args is Map && args['isGuest'] == true) {
      isGuestMode.value = true;
    } else {
      isGuestMode.value = !(_authController?.isAuthenticated ?? false);
    }
  }

  void changeTab(int index) {
    currentTabIndex.value = index;
  }

  void updateDirectorySearch(String query) {
    directoryQuery.value = query;
  }

  void openNotifications() {
    unreadNotifications.value = 0;
    DialogService.showInfoDialog(
      title: 'Notifications & Alerts',
      message:
          '• Ratha Yatra Cultural Meet schedule updated.\n• Odisha Paribar Diaspora Summit registrations are open.',
    );
  }

  void openAiAssistant() {
    DialogService.showInfoDialog(
      title: 'ai_assistant_title'.tr,
      message: 'ai_assistant_desc'.tr,
    );
  }

  void openModulePreview(String title, String description) {
    DialogService.showInfoDialog(
      title: title,
      message: description,
    );
  }
}
