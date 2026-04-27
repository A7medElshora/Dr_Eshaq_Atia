// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'times_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TimesModel _$TimesModelFromJson(Map<String, dynamic> json) => TimesModel(
      time_name: json['time_name'] as String,
      quarter_name: json['quarter_name'] as String,
      state: json['state'] as int,
      pray: json['pray'] as String?,
    );

Map<String, dynamic> _$TimesModelToJson(TimesModel instance) =>
    <String, dynamic>{
      'time_name': instance.time_name,
      'quarter_name': instance.quarter_name,
      'pray': instance.pray,
      'state': instance.state,
    };
