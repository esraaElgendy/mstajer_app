/// Real estate agent model for مستأجر app.
class AgentModel {
  const AgentModel({
    required this.id,
    required this.name,
    required this.title,
    required this.rating,
    required this.reviewCount,
    this.avatarColor,
    this.initials = '',
  });

  final String id;
  final String name;
  final String title;
  final double rating;
  final int reviewCount;
  final int? avatarColor; // Color value for placeholder avatar
  final String initials;
}
