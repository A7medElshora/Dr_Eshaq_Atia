
class PickAppointmentController {



  static String dateFormatted(String date) {
    List<String> dateAsList = date.split('-');
    List<String> reversedDateList = dateAsList.reversed.toList();

    // String dateWithNewFormat = date.replaceAll('-', '/');
    // List<String> dateAsList = dateWithNewFormat.split('');
    // List<String> reversedDate = dateAsList.reversed.toList();
    String formattedDate = reversedDateList.join('/');

    return formattedDate;
  }
}
