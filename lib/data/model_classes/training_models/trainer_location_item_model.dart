class TrainerLocationItem {
  final String lookName;
  final String lookCode;

  const TrainerLocationItem({
    required this.lookName,
    required this.lookCode,
  });

  factory TrainerLocationItem.fromJson(Map<String, dynamic> json) {
    return TrainerLocationItem(
      lookName: (json['lookname'] ?? '').toString(),
      lookCode: (json['lookcode'] ?? '').toString(),
    );
  }
}

