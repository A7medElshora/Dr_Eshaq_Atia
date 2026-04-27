import 'dart:convert';
// / patient_age : 70
// / By_who : "د اسحاق عطيه"
// / date : "2023-12-12T00:00:00"
// / name : "rota virus"
// / age : 4.0
// / patient_id : 1
// / patient_name : "ستيفن اسحاق عطيه"

VaccinationModel vaccinationModelFromJson(String str) => VaccinationModel.fromJson(json.decode(str));
String vaccinationModelToJson(VaccinationModel data) => json.encode(data.toJson());
class VaccinationModel {
  VaccinationModel({
      num? patientAge, 
      String? byWho, 
      String? date, 
      String? name, 
      num? age, 
      num? patientId, 
      String? patientName,}){
    _patientAge = patientAge;
    _byWho = byWho;
    _date = date;
    _name = name;
    _age = age;
    _patientId = patientId;
    _patientName = patientName;
}

  VaccinationModel.fromJson(dynamic json) {
    _patientAge = json['patient_age'];
    _byWho = json['By_who'];
    _date = json['date'];
    _name = json['name'];
    _age = json['age'];
    _patientId = json['patient_id'];
    _patientName = json['patient_name'];
  }
  num? _patientAge;
  String? _byWho;
  String? _date;
  String? _name;
  num? _age;
  num? _patientId;
  String? _patientName;
VaccinationModel copyWith({  num? patientAge,
  String? byWho,
  String? date,
  String? name,
  num? age,
  num? patientId,
  String? patientName,
}) => VaccinationModel(  patientAge: patientAge ?? _patientAge,
  byWho: byWho ?? _byWho,
  date: date ?? _date,
  name: name ?? _name,
  age: age ?? _age,
  patientId: patientId ?? _patientId,
  patientName: patientName ?? _patientName,
);
  num? get patientAge => _patientAge;
  String? get byWho => _byWho;
  String? get date => _date;
  String? get name => _name;
  num? get age => _age;
  num? get patientId => _patientId;
  String? get patientName => _patientName;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['patient_age'] = _patientAge;
    map['By_who'] = _byWho;
    map['date'] = _date;
    map['name'] = _name;
    map['age'] = _age;
    map['patient_id'] = _patientId;
    map['patient_name'] = _patientName;
    return map;
  }

}