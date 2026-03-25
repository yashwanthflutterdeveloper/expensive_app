class GoalModel {
  final String id;
  final String title;
  final double amount;
  final String contributionType; // daily, monthly, yearly
  final String date;

  GoalModel({
    required this.id,
    required this.title,
    required this.amount,
    required this.contributionType,
    required this.date,
  });

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "title": title,
      "amount": amount,
      "contributionType": contributionType,
      "date": date,
    };
  }

  factory GoalModel.fromJson(Map<String, dynamic> json) {
    return GoalModel(
      id: json["id"] ?? "",
      title: json["title"] ?? "",
      amount: (json["amount"] ?? 0).toDouble(),
      contributionType: json["contributionType"] ?? "",
      date: json["date"] ?? "",
    );
  }
}
