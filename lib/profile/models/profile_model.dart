import 'dart:convert';
/// info : [{"name":"ستيفن اسحاق عطيه","id":1,"date":"2023-11-07T00:00:00","attend_id":5552,"waiting2":3,"age":5,"reservation":null,"reservation_time":null,"enter_time":"11:30:00","time":"11:27:00","wieght":0.0,"height":0.0,"head_cm":0.0,"birth_date":"2018-01-15T00:00:00","visit_type":"كشف"}]
/// treatment : [{"treatment":"ZOVIRAX  400 MG / 5 ML  D.S.  SUSP  100 ML","dosage":"بالسرنجة 3.5 سم بالفم كل 8 ساعات"},{"treatment":"Maxilase syrup","dosage":"بالسرنجة 3.5 سم بالفم كل 8 ساعات"},{"treatment":"Brufen syrup","dosage":"بالسرنجة 5 سم بالفم كل 8 ساعات"},{"treatment":"Cetal suspension","dosage":"بالسرنجة 3.5 سم بالفم كل 8 ساعات"},{"treatment":"Catafly oral susp","dosage":"بالسرنجة 5 سم بالفم كل 8 ساعات"},{"treatment":"Orex-EC spray","dosage":"بخاخ للفم 3 مرات يوميا"},{"treatment":"Ximacef suspension  ( 30 ml )","dosage":"بالسرنجة 1.5 سم بالفم 3 مرات يوميا"}]

ProfileModel profileModelFromJson(String str) => ProfileModel.fromJson(json.decode(str));
String profileModelToJson(ProfileModel data) => json.encode(data.toJson());
class ProfileModel {
  ProfileModel({
      List<Info>? info, 
      List<Treatment>? treatment,}){
    _info = info;
    _treatment = treatment;
}

  ProfileModel.fromJson(dynamic json) {
    if (json['info'] != null) {
      _info = [];
      json['info'].forEach((v) {
        _info?.add(Info.fromJson(v));
      });
    }
    if (json['treatment'] != null) {
      _treatment = [];
      json['treatment'].forEach((v) {
        _treatment?.add(Treatment.fromJson(v));
      });
    }
  }
  List<Info>? _info;
  List<Treatment>? _treatment;
ProfileModel copyWith({  List<Info>? info,
  List<Treatment>? treatment,
}) => ProfileModel(  info: info ?? _info,
  treatment: treatment ?? _treatment,
);
  List<Info>? get info => _info;
  List<Treatment>? get treatment => _treatment;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_info != null) {
      map['info'] = _info?.map((v) => v.toJson()).toList();
    }
    if (_treatment != null) {
      map['treatment'] = _treatment?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

/// treatment : "ZOVIRAX  400 MG / 5 ML  D.S.  SUSP  100 ML"
/// dosage : "بالسرنجة 3.5 سم بالفم كل 8 ساعات"

Treatment treatmentFromJson(String str) => Treatment.fromJson(json.decode(str));
String treatmentToJson(Treatment data) => json.encode(data.toJson());
class Treatment {
  Treatment({
      String? treatment, 
      String? dosage,}){
    _treatment = treatment;
    _dosage = dosage;
}

  Treatment.fromJson(dynamic json) {
    _treatment = json['treatment'];
    _dosage = json['dosage'];
  }
  String? _treatment;
  String? _dosage;
Treatment copyWith({  String? treatment,
  String? dosage,
}) => Treatment(  treatment: treatment ?? _treatment,
  dosage: dosage ?? _dosage,
);
  String? get treatment => _treatment;
  String? get dosage => _dosage;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['treatment'] = _treatment;
    map['dosage'] = _dosage;
    return map;
  }

}

/// name : "ستيفن اسحاق عطيه"
/// id : 1
/// date : "2023-11-07T00:00:00"
/// attend_id : 5552
/// waiting2 : 3
/// age : 5
/// reservation : null
/// reservation_time : null
/// enter_time : "11:30:00"
/// time : "11:27:00"
/// wieght : 0.0
/// height : 0.0
/// head_cm : 0.0
/// birth_date : "2018-01-15T00:00:00"
/// visit_type : "كشف"

Info infoFromJson(String str) => Info.fromJson(json.decode(str));
String infoToJson(Info data) => json.encode(data.toJson());
class Info {
  Info({
      String? name, 
      num? id, 
      String? date, 
      num? attendId, 
      num? waiting2, 
      num? age, 
      dynamic reservation, 
      dynamic reservationTime, 
      String? enterTime, 
      String? time, 
      num? wieght, 
      num? height, 
      num? headCm, 
      String? birthDate, 
      String? visitType,}){
    _name = name;
    _id = id;
    _date = date;
    _attendId = attendId;
    _waiting2 = waiting2;
    _age = age;
    _reservation = reservation;
    _reservationTime = reservationTime;
    _enterTime = enterTime;
    _time = time;
    _wieght = wieght;
    _height = height;
    _headCm = headCm;
    _birthDate = birthDate;
    _visitType = visitType;
}

  Info.fromJson(dynamic json) {
    _name = json['name'];
    _id = json['id'];
    _date = json['date'];
    _attendId = json['attend_id'];
    _waiting2 = json['waiting2'];
    _age = json['age'];
    _reservation = json['reservation'];
    _reservationTime = json['reservation_time'];
    _enterTime = json['enter_time'];
    _time = json['time'];
    _wieght = json['wieght'];
    _height = json['height'];
    _headCm = json['head_cm'];
    _birthDate = json['birth_date'];
    _visitType = json['visit_type'];
  }
  String? _name;
  num? _id;
  String? _date;
  num? _attendId;
  num? _waiting2;
  num? _age;
  dynamic _reservation;
  dynamic _reservationTime;
  String? _enterTime;
  String? _time;
  num? _wieght;
  num? _height;
  num? _headCm;
  String? _birthDate;
  String? _visitType;
Info copyWith({  String? name,
  num? id,
  String? date,
  num? attendId,
  num? waiting2,
  num? age,
  dynamic reservation,
  dynamic reservationTime,
  String? enterTime,
  String? time,
  num? wieght,
  num? height,
  num? headCm,
  String? birthDate,
  String? visitType,
}) => Info(  name: name ?? _name,
  id: id ?? _id,
  date: date ?? _date,
  attendId: attendId ?? _attendId,
  waiting2: waiting2 ?? _waiting2,
  age: age ?? _age,
  reservation: reservation ?? _reservation,
  reservationTime: reservationTime ?? _reservationTime,
  enterTime: enterTime ?? _enterTime,
  time: time ?? _time,
  wieght: wieght ?? _wieght,
  height: height ?? _height,
  headCm: headCm ?? _headCm,
  birthDate: birthDate ?? _birthDate,
  visitType: visitType ?? _visitType,
);
  String? get name => _name;
  num? get id => _id;
  String? get date => _date;
  num? get attendId => _attendId;
  num? get waiting2 => _waiting2;
  num? get age => _age;
  dynamic get reservation => _reservation;
  dynamic get reservationTime => _reservationTime;
  String? get enterTime => _enterTime;
  String? get time => _time;
  num? get wieght => _wieght;
  num? get height => _height;
  num? get headCm => _headCm;
  String? get birthDate => _birthDate;
  String? get visitType => _visitType;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = _name;
    map['id'] = _id;
    map['date'] = _date;
    map['attend_id'] = _attendId;
    map['waiting2'] = _waiting2;
    map['age'] = _age;
    map['reservation'] = _reservation;
    map['reservation_time'] = _reservationTime;
    map['enter_time'] = _enterTime;
    map['time'] = _time;
    map['wieght'] = _wieght;
    map['height'] = _height;
    map['head_cm'] = _headCm;
    map['birth_date'] = _birthDate;
    map['visit_type'] = _visitType;
    return map;
  }

}