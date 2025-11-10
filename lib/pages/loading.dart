import 'package:flutter/material.dart';
import '../services/time.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class loading extends StatefulWidget {
  const loading({super.key});

  @override
  State<loading> createState() => _loadingState();
}

class _loadingState extends State<loading> {
  void setupWorldTime() async {
    worldTime instance = worldTime(
      location: 'cameroon',
      flag: 'cameroon.png',
      link: 'Europe/London',
    );
    await instance.getTime();
    Navigator.pushReplacementNamed(
      context,
      '/home',
      arguments: {
        'location': instance.location,
        'flag': instance.flag,
        'time': instance.time,
        'isDaytime': instance.isDaytime,
      },
    );
  }

  @override
  void initState() {
    super.initState();
    setupWorldTime();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.lightBlue,
      body: Center(
        child: 
        Padding(
          padding: const EdgeInsets.fromLTRB(0.0, 350, 0.0, 0.0),
          child: Column(
            children: [
              SpinKitFadingCube(
                size: 50.0,
                itemBuilder: (BuildContext context, int index) {
                  return DecoratedBox(
                    decoration: BoxDecoration(
                      color: index.isEven ? Colors.white : Colors.white,
                    ),
                  );
                },
              ),
              SizedBox(height: 40,),
              Text('loading please...' , style: TextStyle(color: Colors.white, fontSize: 19.0),)
            ],
          ),
        ),
       
      ),
    );
  }
}
