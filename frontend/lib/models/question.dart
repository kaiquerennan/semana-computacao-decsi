class Question {
  final String id;
  final String eventId;
  final String userId;
  final String userName;
  final String text;
  final bool isAnonymous;
  final int votes;
  final DateTime createdAt;

  Question({
    required this.id,
    required this.eventId,
    required this.userId,
    required this.userName,
    required this.text,
    required this.isAnonymous,
    required this.votes,
    required this.createdAt,
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      id: json['id'] as String,
      eventId: json['eventId'] as String,
      userId: json['userId'] as String,
      userName: json['userName'] as String,
      text: json['text'] as String,
      isAnonymous: json['isAnonymous'] as bool,
      votes: json['votes'] as int,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  Map<String, dynamic> toJson() => {
        'eventId': eventId,
        'userId': userId,
        'userName': userName,
        'text': text,
        'isAnonymous': isAnonymous,
      };
}
