import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  //variale that will get the data from previous screen sending data which is loading screen
  Map data = {};

  @override
  Widget build(BuildContext context) {
    //writing code that will get those data before we assign them to the data map varibale

    data = data.isNotEmpty ? data : ModalRoute.of(context)?.settings.arguments as Map;
    print(data);

    String bgimage = data['isDaytime'] ? 'day.png' : 'night.png';
    Color textColor = data['isDaytime'] ? Colors.black : Colors.white;
    Color bgcolor = data['isDaytime']
        ? const Color.fromARGB(255, 255, 255, 255)
        : const Color.fromARGB(255, 39, 60, 181);
    Color loc = data['isDaytime'] ? Colors.black : const Color.fromARGB(255, 5, 5, 5);

    return Scaffold(
      backgroundColor: bgcolor,
      body: SafeArea(
        child: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/$bgimage'),
              fit: BoxFit.cover,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(0.0, 120, 0.0, 0.0),
            child: Column(
              children: [
                ElevatedButton.icon(
                  onPressed: () async {
                    // as we are navigating to this screen we are waiting for some sort of data thats why we using the async await
                    dynamic result = await Navigator.pushNamed(
                      context,
                      '/location',
                    );
                    //so we are overwriting the map data using the usetate function to change its value with the data we got
                    setState(() {
                      data = {
                        'time': result['time'],
                        'location': result['location'],
                        'isDaytime': result['isDaytime'],
                        'flag': result['flag']
                      };
                    });
                  },
                  icon: Icon(Icons.edit_location, color: loc),

                  label: Text('Edit location', style: TextStyle(color: loc)),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      data['location'],
                      style: TextStyle(
                        fontSize: 28,
                        letterSpacing: 2,
                        color: textColor,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                Text(
                  data['time'],
                  style: TextStyle(
                    fontSize: 66,
                    letterSpacing: 2,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
