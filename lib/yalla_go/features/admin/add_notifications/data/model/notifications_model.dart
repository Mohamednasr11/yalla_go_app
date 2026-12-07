import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive_ce/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'notifications_model.g.dart';

@JsonSerializable()
@HiveType(typeId: 2)
class NotificationsModel extends HiveObject {
  NotificationsModel({
    required this.title,
    required this.body,
    required this.createdAt,
    this.id,
  });

  factory NotificationsModel.fromJson(Map<String, dynamic> json) {
    return NotificationsModel(
      title: json['title']?.toString() ?? '',
      body: json['body']?.toString() ?? '',
      createdAt: _dateTimeFromTimestamp(json['createdAt']),
      id: json['id']?.toString(),
    );
  }

  @HiveField(0)
  String? id;
  @HiveField(1)
  String title;
  @HiveField(2)
  String body;
  @HiveField(3)
  @JsonKey(fromJson: _dateTimeFromTimestamp, toJson: _dateTimeToTimestamp)
  final DateTime createdAt;

  Map<String, dynamic> toJson() => _$NotificationsModelToJson(this);

  static DateTime _dateTimeFromTimestamp(dynamic timestamp) {
    if (timestamp is Timestamp) {
      return timestamp.toDate();
    }
    if (timestamp is String) {
      return DateTime.parse(timestamp);
    }
    return DateTime.now();
  }

  static dynamic _dateTimeToTimestamp(DateTime dateTime) =>
      Timestamp.fromDate(dateTime);

  NotificationsModel copyWith({
    String? id,
    String? title,
    String? body,
    DateTime? createdAt,
  }) {
    return NotificationsModel(
      id: id ?? this.id,
      title: title ?? this.title,
      body: body ?? this.body,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  String toString() {
    return 'NotificationsModel('
        'id: $id, '
        'title: $title, '
        'body: $body, '
        'createdAt: $createdAt'
        ')';
  }
}
