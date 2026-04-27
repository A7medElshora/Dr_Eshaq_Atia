import 'dart:convert';
/// id : "5632"
/// patient_id : "3"
/// name : "يوسف ابراهيم محمد ى"
/// date : "14/12/2023"
/// time_name : "10:00:00"
/// quarter_name : "كشف انترنت"
/// p_name : ""
/// sorting : null
/// attend_time : null
/// current_sort : ""

ReservationDataModel reservationDataModelFromJson(String str) => ReservationDataModel.fromJson(json.decode(str));
String reservationDataModelToJson(ReservationDataModel data) => json.encode(data.toJson());
class ReservationDataModel {
  ReservationDataModel({
      String? id, 
      String? patientId, 
      String? name, 
      String? date, 
      String? timeName, 
      String? quarterName, 
      String? pName, 
      dynamic sorting, 
      dynamic attendTime, 
      String? currentSort,}){
    _id = id;
    _patientId = patientId;
    _name = name;
    _date = date;
    _timeName = timeName;
    _quarterName = quarterName;
    _pName = pName;
    _sorting = sorting;
    _attendTime = attendTime;
    _currentSort = currentSort;
}

  ReservationDataModel.fromJson(dynamic json) {
    _id = json['id'];
    _patientId = json['patient_id'];
    _name = json['name'];
    _date = json['date'];
    _timeName = json['time_name'];
    _quarterName = json['quarter_name'];
    _pName = json['p_name'];
    _sorting = json['sorting'];
    _attendTime = json['attend_time'];
    _currentSort = json['current_sort'];
  }
  String? _id;
  String? _patientId;
  String? _name;
  String? _date;
  String? _timeName;
  String? _quarterName;
  String? _pName;
  dynamic _sorting;
  dynamic _attendTime;
  String? _currentSort;
ReservationDataModel copyWith({  String? id,
  String? patientId,
  String? name,
  String? date,
  String? timeName,
  String? quarterName,
  String? pName,
  dynamic sorting,
  dynamic attendTime,
  String? currentSort,
}) => ReservationDataModel(  id: id ?? _id,
  patientId: patientId ?? _patientId,
  name: name ?? _name,
  date: date ?? _date,
  timeName: timeName ?? _timeName,
  quarterName: quarterName ?? _quarterName,
  pName: pName ?? _pName,
  sorting: sorting ?? _sorting,
  attendTime: attendTime ?? _attendTime,
  currentSort: currentSort ?? _currentSort,
);
  String? get id => _id;
  String? get patientId => _patientId;
  String? get name => _name;
  String? get date => _date;
  String? get timeName => _timeName;
  String? get quarterName => _quarterName;
  String? get pName => _pName;
  dynamic get sorting => _sorting;
  dynamic get attendTime => _attendTime;
  String? get currentSort => _currentSort;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['patient_id'] = _patientId;
    map['name'] = _name;
    map['date'] = _date;
    map['time_name'] = _timeName;
    map['quarter_name'] = _quarterName;
    map['p_name'] = _pName;
    map['sorting'] = _sorting;
    map['attend_time'] = _attendTime;
    map['current_sort'] = _currentSort;
    return map;
  }

}