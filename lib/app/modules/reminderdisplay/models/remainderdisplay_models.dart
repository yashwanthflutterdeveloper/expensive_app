class ReminderDisplayModel {
  final String id;
  final String title;
  final double amount;
  final String frequency;
  final String date;

  ReminderDisplayModel({
    required this.id,
    required this.title,
    required this.amount,
    required this.frequency,
    required this.date,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'amount': amount,
    'frequency': frequency,
    'date': date,
  };

  factory ReminderDisplayModel.fromJson(Map<String, dynamic> json) => ReminderDisplayModel(
    id: json['id'],
    title: json['title'],
    amount: (json['amount'] as num).toDouble(),
    frequency: json['frequency'],
    date: json['date'],
  );
}