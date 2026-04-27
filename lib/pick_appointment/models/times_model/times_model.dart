import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'times_model.g.dart';

@JsonSerializable()
class TimesModel extends Equatable {
  final String time_name, quarter_name;
  final String? pray;
  final int state;

  const TimesModel(
      {required this.time_name,
      required this.quarter_name,
      required this.state,
      this.pray});

  factory TimesModel.fromJson(Map<String, dynamic> data) =>
      _$TimesModelFromJson(data);

  Map<String, dynamic> toJson() => _$TimesModelToJson(this);

  @override
  List<Object?> get props => [time_name, quarter_name, pray, state];
}
