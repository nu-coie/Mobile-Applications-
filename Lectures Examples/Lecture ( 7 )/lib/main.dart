import 'dart:convert';
import 'package:geolocator/geolocator.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'constant.dart';
import 'package:intl/intl.dart';
import 'package:http/http.dart' as http;

void main()=> runApp(MaterialApp(home: HomePage( ),));

class HomePage extends StatefulWidget
{
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  bool isTextFieldVisible = false;
  TextEditingController cityController = TextEditingController();
  late int condition = 10;
  late double tempreature = 22.0;
  late String cityName = 'Null';
  late double speed = 0.0;
  late int humidity = 0;
  late String ConditionEmoji = '🌨️';
  late String Message = '';

  late int unixTimestamp ;

  late String dayName = 'Tuesday';
  late String md = 'Nov 26';
  late String time = '11:15';


  Future GetWEather () async
  {
    LocationPermission permission = await Geolocator.requestPermission();

    if(permission == LocationPermission.denied)
      {
        print("Error");
      }
    else
      {
        print("objectk");
        Position position = await Geolocator.getCurrentPosition();

        final long = position.longitude;
        final lat = position.latitude;

        http.Response response =await http.get(Uri.parse('https://api.openweathermap.org/data/2.5/weather?lat=$lat&lon=$long&appid=abe6f24f2d68edde13d556d363c0be58&units=metric'));

        print(response.statusCode);
        if(response.statusCode == 200)
          {
            print(response.body);

            final weather = jsonDecode(response.body);

             setState(() {

              cityName = weather['name'];
              condition = weather['weather'][0]['id'];
              var lat = weather['coord']['lat'];
              tempreature = weather['main']['temp'];

              cityName = weather['name'];

              unixTimestamp = weather['timezone'];
              humidity = weather['main']['humidity'];
              speed = weather['wind']['speed'];

             // ConditionEmoji = Weather.getWeatherIcon(condition);


              // In below Part we will extract the values of Day/Month/Time
              var timezoneOffsetInSeconds = weather['dt']; // Offset in seconds from the API
              final dateTime = DateTime.fromMillisecondsSinceEpoch(timezoneOffsetInSeconds * 1000);
              // Format the DateTime
              dayName = DateFormat('EEEE').format(dateTime); // Day of the week
              md = DateFormat('dd MMM.').format(dateTime); // Month and day
              time = DateFormat('HH:mm').format(dateTime);
            });
          }
      }
  }

@override
  void initState() {
    // TODO: implement initState
    super.initState();
    GetWEather ();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('images/bg.gif'),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
                Colors.white.withOpacity(0.8), BlendMode.dstATop),
          ),
        ),
        constraints: BoxConstraints.expand(),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
//----------------------------- NavBar Buttons -------------------------------------
                  TextButton(
                    onPressed: ()
                    {

                    },
                    child: Icon(Icons.near_me, size: 40.0, color: Colors.white,),
                  ),
                  TextButton(
                    onPressed: ()
                    {
                    },
                    child: Icon(
                      Icons.search_rounded, size: 40.0, color: Colors.white,
                    ),
                  ),
                ],
              ),
              if (isTextFieldVisible)
                Padding(
                  padding: EdgeInsets.all(8.0),
                  child: TextField(
                    controller: cityController,
                    style: TextStyle(color: Colors.black),
                    decoration: InputDecoration(
                      hintText: 'Enter City Name',
                      hintStyle: TextStyle(color: Colors.black),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                      ),
                      suffixIcon: IconButton(
                        icon: Icon(Icons.check),
                        onPressed: ()
                        {
                        },
                      ),
                    ),
                  ),
                ),

//----------------------------- Recommendation  & City Name  ----------------------------------------------

              Padding(
                padding: EdgeInsets.only(right: 15.0),
                child: Text(
                  '$cityName',
                  textAlign: TextAlign.right,
                  style: kMessageTextStyle,
                ),
              ),
//----------------------------- Temperature ----------------------------------------------

              Padding(
                padding: EdgeInsets.only(left: 15.0),
                child: Row(
                  children: [

                    Text(
                      '${tempreature.toInt()}°',
                      style: kTempTextStyle,
                    ),

//----------------------------- Temperature Icon----------------------------------------------

                    Text(
                      '$ConditionEmoji',
                      style: kConditionTextStyle,
                    ),
                  ],
                ),
              ),

//----------------------------- Date ( Day Name | Mon Day | Time ) ----------------------------------------------
              Text(
                '$dayName | $md | $time',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 30.0,
                ),
              ),
//-----------------------------Divider----------------------------------------------
              Divider(color: Colors.white),

//-----------------------------Wind Speed  | humidity----------------------------------------------

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      FaIcon(
                        FontAwesomeIcons.wind,
                        color: Colors.white,
                        size: 20,
                      ),
                      SizedBox(
                        height: 30,
                      ),
                      Text(
                        speed.toString(),
                        style: TextStyle(
                            fontSize: 20.0, fontWeight: FontWeight.w900),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      FaIcon(
                        FontAwesomeIcons.gauge,
                        color: Colors.white,
                        size: 20,
                      ),
                      SizedBox(
                        height: 30,
                      ),
                      Text(
                        '1.0 m/s',
                        style: TextStyle(
                          fontSize: 20.0,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      FaIcon(
                        FontAwesomeIcons.droplet,
                        color: Colors.white,
                        size: 20,
                      ),
                      SizedBox(
                        height: 30,
                      ),
                      Text(
                        humidity.toString(),
                        style: TextStyle(
                          fontSize: 20.0,
                        ),
                      ),
                    ],
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}