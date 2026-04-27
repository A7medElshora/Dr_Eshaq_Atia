import 'dart:convert';
/// date : "14/12/2023"
/// time_name : "10:02 AM"
/// quarter_name : "كشف انترنت"
/// sorting : "1"
/// p_name : "يوسف ابراهيم محمد ى"
/// current_sort : "1"

ReservationDetailsModel reservationDetailsModelFromJson(String str) => ReservationDetailsModel.fromJson(json.decode(str));
String reservationDetailsModelToJson(ReservationDetailsModel data) => json.encode(data.toJson());
class ReservationDetailsModel {
  ReservationDetailsModel({
      String? date, 
      String? timeName, 
      String? quarterName, 
      String? sorting, 
      String? pName, 
      String? currentSort,}){
    _date = date;
    _timeName = timeName;
    _quarterName = quarterName;
    _sorting = sorting;
    _pName = pName;
    _currentSort = currentSort;
}

  ReservationDetailsModel.fromJson(dynamic json) {
    _date = json['date'];
    _timeName = json['time_name'];
    _quarterName = json['quarter_name'];
    _sorting = json['sorting'];
    _pName = json['p_name'];
    _currentSort = json['current_sort'];
  }
  String? _date;
  String? _timeName;
  String? _quarterName;
  String? _sorting;
  String? _pName;
  String? _currentSort;
ReservationDetailsModel copyWith({  String? date,
  String? timeName,
  String? quarterName,
  String? sorting,
  String? pName,
  String? currentSort,
}) => ReservationDetailsModel(  date: date ?? _date,
  timeName: timeName ?? _timeName,
  quarterName: quarterName ?? _quarterName,
  sorting: sorting ?? _sorting,
  pName: pName ?? _pName,
  currentSort: currentSort ?? _currentSort,
);
  String? get date => _date;
  String? get timeName => _timeName;
  String? get quarterName => _quarterName;
  String? get sorting => _sorting;
  String? get pName => _pName;
  String? get currentSort => _currentSort;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['date'] = _date;
    map['time_name'] = _timeName;
    map['quarter_name'] = _quarterName;
    map['sorting'] = _sorting;
    map['p_name'] = _pName;
    map['current_sort'] = _currentSort;
    return map;
  }

}