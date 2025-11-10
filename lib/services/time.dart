import 'package:http/http.dart' as http;
import 'dart:convert';
//below makes the time more readabel like from  2025-11-10 13:25:56.568Z to 1:25 pm
import 'package:intl/intl.dart';

class worldTime {
  String location; // location name for UI
  late String time; // time of the location
  String flag; // url for the flag of the place
  String link; // API path, e.g., "Africa/Douala"
  late bool isDaytime; //if its day true else false

  worldTime({required this.location, required this.flag, required this.link});

  Future<void> getTime() async {
    try {
      // define the API URL
      var url = Uri.https('world-time-api3.p.rapidapi.com', '/timezone/$link');

      // send GET request with headers
      http.Response response = await http.get(
        url,
        headers: {
          'x-rapidapi-host': 'world-time-api3.p.rapidapi.com',
          'x-rapidapi-key':
              'd36d3e9274msh7be563b298693f3p1c2c65jsn0bc1e717cb22',
        },
      );

      if (response.statusCode != 200) {
        throw Exception('Failed to fetch time data');
      }

      Map<String, dynamic> data = jsonDecode(response.body);

      // extract datetime from API response
      String datetime =
          data['datetime']; // e.g., "2025-11-10T15:43:21.123456+01:00"
      String offset = data['utc_offset'];
      offset = offset.substring(1, 3);

      // parse DateTime
      DateTime now = DateTime.parse(datetime);
      now = now.add(Duration(hours: int.parse(offset)));

      //checking if its day time or not using condition
      isDaytime = now.hour > 6 && now.hour < 17 ? true : false;
      // set class attribute
      time = DateFormat.jm().format(now);
    } catch (e) {
      print('Error fetching time for $link: $e');
      time = 'Could not get time';
    }
  }
}
