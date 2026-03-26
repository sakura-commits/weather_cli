import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:weather_cli/weather_cli.dart' as weather_cli;
import 'package:dotenv/dotenv.dart';

Future<void> main(List<String> arguments) async {
  var env = DotEnv()..load();
  String local =  getUserLocation();
  if (local.isEmpty){
    print('please enter a location');
    return;
   
  }else{
     print('Fetching weather for $local');
  }
  final  weatherData = await getWeather(local, env);
  print(weatherData);
}

String getUserLocation(){
stdout.write('Enter your location:');
return  stdin.readLineSync() ?? '';
}

Future<String> getWeather(String location, DotEnv env) async {
  final apiKey = env['OPENWEATHER_API_KEY'];


  final encodedCity = Uri.encodeComponent(location);


  final url = Uri.parse(
  'https://api.openweathermap.org/data/2.5/weather?q=$encodedCity&appid=$apiKey&units=metric'
);


  try {
    final response = await http.get(url);
    
    // Status 200 means success!
    if (response.statusCode == 200) {
      return response.body; 
    } else {
      return 'Error: ${response.statusCode}. ${response.body}';
    }
  } catch (e) {
    return 'Connection Error: $e';
  }
}

