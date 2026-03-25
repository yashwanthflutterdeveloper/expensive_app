class GoalsDisplayModel {
  final String id;
  final String title;
  final double amount; // total amount required
  final double savedAmount; // amount saved so far
  final String contributionType; // Daily/Monthly/Yearly
  final String date;

  GoalsDisplayModel({
    required this.id,
    required this.title,
    required this.amount,
    required this.savedAmount,
    required this.contributionType,
    required this.date,
  });

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "title": title,
      "amount": amount,
      "savedAmount": savedAmount,
      "contributionType": contributionType,
      "date": date,
    };
  }

  factory GoalsDisplayModel.fromJson(Map<String, dynamic> json) {
    return GoalsDisplayModel(
      id: json["id"] ?? "",
      title: json["title"] ?? "",
      amount: (json["amount"] ?? 0).toDouble(),
      savedAmount: (json["savedAmount"] ?? 0).toDouble(),
      contributionType: json["contributionType"] ?? "",
      date: json["date"] ?? "",
    );
  }
}
