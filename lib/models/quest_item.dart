class QuestItem {
  final String id;
  final String title;
  final String rank;
  final String reward;
  final String description;
  final String imageUrl;
  final bool complete;

  QuestItem({
    required this.id,
    required this.title,
    required this.rank,
    required this.reward,
    required this.description,
    required this.imageUrl,
    required this.complete,
  });

  QuestItem copyWith({
    String? id,
    String? title,
    String? rank,
    String? reward,
    String? description,
    String? imageUrl,
    bool? complete,
  }) {
    return QuestItem(
      id: id ?? this.id,
      title: title ?? this.title,
      rank: rank ?? this.rank,
      reward: reward ?? this.reward,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      complete: complete ?? this.complete,
    );
  }
}
