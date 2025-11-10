import 'package:flutter/material.dart';
import '../services/time.dart';

class Choose extends StatefulWidget {
  const Choose({super.key});

  @override
  State<Choose> createState() => _ChooseState();
}

class _ChooseState extends State<Choose> {
  List<worldTime> locations = [
    worldTime(location: 'Douala', flag: 'cameroon.png', link: 'Africa/Douala'),
    worldTime(location: 'New York', flag: 'usa.png', link: 'America/New_York'),
    worldTime(
      location: 'Los Angeles',
      flag: 'usa.png',
      link: 'America/Los_Angeles',
    ),
    worldTime(location: 'Chicago', flag: 'usa.png', link: 'America/Chicago'),

    worldTime(
      location: 'Mexico City',
      flag: 'mexico.png',
      link: 'America/Mexico_City',
    ),
    worldTime(
      location: 'Buenos Aires',
      flag: 'argentina.png',
      link: 'America/Argentina/Buenos_Aires',
    ),

    worldTime(
      location: 'Rio de Janeiro',
      flag: 'brazil.png',
      link: 'America/Sao_Paulo',
    ),
  ];

  @override
  void initState() {
    super.initState();
  }

  void updateTime(index) async {
    worldTime instance = locations[index];
    await instance.getTime();
    //navigating to home screen
    //we use .pop here because we are going back to the previous home page so we are popping off the choice page but in the loading screen we are using replacmeent
    Navigator.pop(context, {
     'location': instance.location,
        'flag': instance.flag,
        'time': instance.time,
        'isDaytime': instance.isDaytime,
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 126, 137, 140),
      appBar: AppBar(
        title: Text('Choose Location'),
        backgroundColor: Colors.white,
        centerTitle: true,
        elevation: 0.0,
      ),
      body:
          //shall create a widget for each item in the list by iterating through each of them
          ListView.builder(
            itemCount: locations.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 1.0,
                  horizontal: 10.0,
                ),
                child: Card(
                  child: ListTile(
                    onTap: () {
                      updateTime(index);
                    },
                    title: Text(locations[index].location),
                    leading: CircleAvatar(
                      backgroundImage: AssetImage(
                        'assets/${locations[index].flag}',
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
    );
  }
}
