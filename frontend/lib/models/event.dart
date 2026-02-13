class Event {
  final String id;
  final String title;
  final String description;
  final String speaker;
  final String location;
  final DateTime startTime;
  final DateTime endTime;
  final String category;
  final int? maxParticipants;

  Event({
    required this.id,
    required this.title,
    required this.description,
    required this.speaker,
    required this.location,
    required this.startTime,
    required this.endTime,
    required this.category,
    this.maxParticipants,
  });

  factory Event.fromJson(Map<String, dynamic> json) {
    return Event(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      speaker: json['speaker'] as String,
      location: json['location'] as String,
      startTime: DateTime.parse(json['startTime'] as String),
      endTime: DateTime.parse(json['endTime'] as String),
      category: json['category'] as String,
      maxParticipants: json['maxParticipants'] as int?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'speaker': speaker,
        'location': location,
        'startTime': startTime.toIso8601String(),
        'endTime': endTime.toIso8601String(),
        'category': category,
        'maxParticipants': maxParticipants,
      };
}
