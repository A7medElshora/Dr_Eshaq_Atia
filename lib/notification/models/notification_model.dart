import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'notification_model.g.dart';

@JsonSerializable()
class NotificationModel extends Equatable {
  final int id;
  final String? title, text, date, time;

  const NotificationModel(
      {required this.id, this.title, this.text, this.date, this.time});

  factory NotificationModel.fromJson(Map<String, dynamic> data) =>
      _$NotificationModelFromJson(data);

  Map<String, dynamic> toJson() => _$NotificationModelToJson(this);

  @override
  List<Object?> get props => [id, title, text, date, time];
}
