import 'dart:convert';
/// speciality : "عظام"
/// doctor : "مجدى سمير"
/// doctor_mobile : "010"
/// photo : ""
/// about_doctor : "نص تعريفى عن تاريخ الطبيب ومعلومات عن خبراته العلميةعلومات عن خبراته العلمي"
/// content : "هذا النص هو مثال لنص يمكن أن يستبدل في نفس المساحة، لقد تم توليد هذا النص من مولد النص العربى، حيث يمكنك أن تولد مثل هذا النص أو العديد من النصوص الأخرى إضافة إلى زيادة عدد الحروف التى يولدها التطبيق. إذا كنت تحتاج إلى عدد أكبر من الفقرات يتيح لك مولد النص العربى زيادة عدد الفقرات كما تريد، النص لن يبدو مقسما ولا يحوي أخطاء لغوية، مولد النص العربى مفيد لمصممي المواقع على وجه الخصوص، حيث يحتاج العميل فى كثير من الأحيان أن يطلع على صورة حقيقية لتصميم الموقع. ومن هنا وجب على المصمم أن يضع نصوصا مؤقتة على التصميم ليظهر للعميل الشكل كاملاً،دور مولد النص العربى أن يوفر على المصمم عناء البحث عن نص بديل لا علاقة له بالموضوع الذى يتحدث عنه التصميم فيظهر بشكل لا يليق. هذا النص يمكن أن يتم تركيبه على أي تصميم دون مشكلة فلن يبدو وكأنه نص منسوخ، غير منظم، غير منسق، أو حتى غير مفهوم. لأنه مازال نصاً بديلاً ومؤقتاً.  هذا النص هو مثال لنص يمكن أن يستبدل في نفس المساحة، لقد تم توليد هذا النص من مولد النص العربى، حيث يمكنك أن تولد مثل هذا النص أو العديد من النصوص الأخرى إضافة إلى زيادة عدد الحروف التى يولدها التطبيق. إذا كنت تحتاج إلى عدد أكبر من الفقرات يتيح لك مولد النص العربى زيادة عدد الفقرات كما تريد، النص لن يبدو مقسما ولا يحوي أخطاء لغوية، مولد النص العربى مفيد لمصممي المواقع على وجه الخصوص، حيث يحتاج العميل فى كثير من الأحيان أن يطلع على صورة حقيقية لتصميم الموقع. ومن هنا وجب على المصمم أن يضع نصوصا مؤقتة على التصميم ليظهر للعميل الشكل كاملاً،دور مولد النص العربى أن يوفر على المصمم عناء البحث عن نص بديل لا علاقة له بالموضوع الذى يتحدث عنه التصميم فيظهر بشكل لا يليق. هذا النص يمكن أن يتم تركيبه على أي تصميم دون مشكلة فلن يبدو وكأنه نص منسوخ، غير منظم، غير منسق، أو حتى غير مفهوم. لأنه مازال نصاً بديلاً ومؤقتاً."
/// facebook : "alqsem@face_boo"
/// tweeter : "alqasem@tweetert"
/// whats_up : "+2000000000000"
/// clinic_mobile : "+2000000000000"
/// address : "cairo_Egypt"
/// telephone : "021558877555"

ClinicModel clinicModelFromJson(String str) => ClinicModel.fromJson(json.decode(str));
String clinicModelToJson(ClinicModel data) => json.encode(data.toJson());
class ClinicModel {
  ClinicModel({
      String? speciality, 
      String? doctor, 
      String? doctorMobile, 
      String? photo, 
      String? aboutDoctor, 
      String? content, 
      String? facebook, 
      String? tweeter, 
      String? whatsUp, 
      String? clinicMobile, 
      String? address, 
      String? telephone,}){
    _speciality = speciality;
    _doctor = doctor;
    _doctorMobile = doctorMobile;
    _photo = photo;
    _aboutDoctor = aboutDoctor;
    _content = content;
    _facebook = facebook;
    _tweeter = tweeter;
    _whatsUp = whatsUp;
    _clinicMobile = clinicMobile;
    _address = address;
    _telephone = telephone;
}

  ClinicModel.fromJson(dynamic json) {
    _speciality = json['speciality'];
    _doctor = json['doctor'];
    _doctorMobile = json['doctor_mobile'];
    _photo = json['photo'];
    _aboutDoctor = json['about_doctor'];
    _content = json['content'];
    _facebook = json['facebook'];
    _tweeter = json['tweeter'];
    _whatsUp = json['whats_up'];
    _clinicMobile = json['clinic_mobile'];
    _address = json['address'];
    _telephone = json['telephone'];
  }
  String? _speciality;
  String? _doctor;
  String? _doctorMobile;
  String? _photo;
  String? _aboutDoctor;
  String? _content;
  String? _facebook;
  String? _tweeter;
  String? _whatsUp;
  String? _clinicMobile;
  String? _address;
  String? _telephone;
ClinicModel copyWith({  String? speciality,
  String? doctor,
  String? doctorMobile,
  String? photo,
  String? aboutDoctor,
  String? content,
  String? facebook,
  String? tweeter,
  String? whatsUp,
  String? clinicMobile,
  String? address,
  String? telephone,
}) => ClinicModel(  speciality: speciality ?? _speciality,
  doctor: doctor ?? _doctor,
  doctorMobile: doctorMobile ?? _doctorMobile,
  photo: photo ?? _photo,
  aboutDoctor: aboutDoctor ?? _aboutDoctor,
  content: content ?? _content,
  facebook: facebook ?? _facebook,
  tweeter: tweeter ?? _tweeter,
  whatsUp: whatsUp ?? _whatsUp,
  clinicMobile: clinicMobile ?? _clinicMobile,
  address: address ?? _address,
  telephone: telephone ?? _telephone,
);
  String? get speciality => _speciality;
  String? get doctor => _doctor;
  String? get doctorMobile => _doctorMobile;
  String? get photo => _photo;
  String? get aboutDoctor => _aboutDoctor;
  String? get content => _content;
  String? get facebook => _facebook;
  String? get tweeter => _tweeter;
  String? get whatsUp => _whatsUp;
  String? get clinicMobile => _clinicMobile;
  String? get address => _address;
  String? get telephone => _telephone;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['speciality'] = _speciality;
    map['doctor'] = _doctor;
    map['doctor_mobile'] = _doctorMobile;
    map['photo'] = _photo;
    map['about_doctor'] = _aboutDoctor;
    map['content'] = _content;
    map['facebook'] = _facebook;
    map['tweeter'] = _tweeter;
    map['whats_up'] = _whatsUp;
    map['clinic_mobile'] = _clinicMobile;
    map['address'] = _address;
    map['telephone'] = _telephone;
    return map;
  }

}