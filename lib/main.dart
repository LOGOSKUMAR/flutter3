import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class Bus {
  String route;
  String time;
  String destination;
  int seats;
  Bus({required this.route, required this.time, required this.destination, required this.seats});
}

class MyApp extends StatelessWidget {
  MyApp({super.key});
  final List<Bus> busList = [
    Bus(route: "A1", time: "08:00 AM", destination: "Central Station", seats: 30),
    Bus(route: "B5", time: "08:30 AM", destination: "Airport", seats: 20),
    Bus(route: "C3", time: "09:00 AM", destination: "City Mall", seats: 25),
    Bus(route: "D7", time: "09:30 AM", destination: "University", seats: 15),
    Bus(route: "E2", time: "10:00 AM", destination: "Hospital", seats: 10),
    Bus(route: "F4", time: "10:30 AM", destination: "Hill Park", seats: 18),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Bus Timetable",
      home: Scaffold(
        appBar: AppBar(
          title: Text('Bus Timetable'),
          backgroundColor: const Color.fromARGB(255, 240, 140, 218),
        ),
        body: ListView.builder(
          itemCount: busList.length,
          itemBuilder: (context, index) {
            final bus = busList[index];
            return Column(
              children: [
                ListTile(
                  leading: CircleAvatar(
                    child: Text(bus.route[0]),
                  ),
                  title: Text("Route ${bus.route} - ${bus.destination}"),
                  subtitle: Text("Departs: ${bus.time}, Seats: ${bus.seats}"),
                  trailing: TextButton(
                    style: TextButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white),
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: Text('Bus Booking Form'),
                          content: Text(
                              "Seat booked on route ${bus.route} to ${bus.destination} at ${bus.time}!"),
                          actions: [
                            TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: Text('OK'))
                          ],
                        ),
                      );
                    },
                    child: Text('Book Seat'),
                  ),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                            "Selected: Route ${bus.route} to ${bus.destination}"),
                        duration: Duration(seconds: 3),
                      ),
                    );
                  },
                ),
                Divider(),
              ],
            );
          },
        ),
      ),
    );
  }
}
