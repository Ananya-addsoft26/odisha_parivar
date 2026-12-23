/// Lightweight presentation models for Home Page events, news, and directory previews.
class PortalEventItem {
  const PortalEventItem({
    required this.title,
    required this.odiaTitle,
    required this.category,
    required this.dateLabel,
    required this.location,
  });

  final String title;
  final String odiaTitle;
  final String category;
  final String dateLabel;
  final String location;
}

class PortalNewsItem {
  const PortalNewsItem({
    required this.title,
    required this.category,
    required this.publishedDate,
    required this.summary,
  });

  final String title;
  final String category;
  final String publishedDate;
  final String summary;
}

class DirectoryOrgItem {
  const DirectoryOrgItem({
    required this.name,
    required this.type,
    required this.location,
    required this.membersCount,
  });

  final String name;
  final String type;
  final String location;
  final String membersCount;
}
