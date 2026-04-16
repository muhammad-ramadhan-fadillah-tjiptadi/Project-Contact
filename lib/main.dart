import 'package:flutter/material.dart';
import 'phone_info.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: MyHomePage(),
    );
  }
}

class RecentCall {
  final String phoneNumber;
  final String country;
  final String time;
  final bool isMissedCall;

  RecentCall({
    required this.phoneNumber,
    required this.country,
    required this.time,
    required this.isMissedCall,
  });
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final List<RecentCall> recentCalls = [
    RecentCall(
      phoneNumber: '+62 812-3456-7890',
      country: 'Indonesia',
      time: '12:30',
      isMissedCall: false,
    ),
    RecentCall(
      phoneNumber: '+62 821-9876-5432',
      country: 'Indonesia',
      time: '11:45',
      isMissedCall: true,
    ),
    RecentCall(
      phoneNumber: '+62 852-1111-2222',
      country: 'Indonesia',
      time: '10:15',
      isMissedCall: false,
    ),
    RecentCall(
      phoneNumber: '+62 831-3333-4444',
      country: 'Indonesia',
      time: '09:30',
      isMissedCall: true,
    ),
    RecentCall(
      phoneNumber: '+62 811-5555-6666',
      country: 'Indonesia',
      time: '08:20',
      isMissedCall: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: IconButton(icon: const Icon(Icons.search), onPressed: () {}),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: IconButton(
              icon: const Icon(Icons.settings),
              onPressed: () {},
            ),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 20, top: 20, bottom: 10),
                child: Text(
                  "Recent",
                  style: TextStyle(fontSize: 24.0, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(left: 50, right: 50, bottom: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text(
                  "All",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                ),
                SizedBox(width: 20),
                Text(
                  "Missed Call",
                  style: TextStyle(color: Colors.grey, fontSize: 14),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: recentCalls.length,
              itemBuilder: (context, index) {
                final call = recentCalls[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8.0,
                    vertical: 4.0,
                  ),
                  child: Card(
                    child: ListTile(
                      // Left side: Clock icon only
                      leading: Icon(
                        Icons.access_time,
                        size: 24,
                        color: Colors.black,
                      ),
                      // Middle: Phone number and country info
                      title: Text(
                        call.phoneNumber,
                        style: TextStyle(
                          fontSize: 14,
                          color: call.isMissedCall
                              ? Colors.black
                              : Colors.black,
                        ),
                      ),
                      subtitle: Row(
                        children: [
                          Icon(Icons.sim_card, size: 14, color: Colors.grey),
                          SizedBox(width: 6),
                          Text(
                            call.country,
                            style: TextStyle(color: Colors.grey, fontSize: 12),
                          ),
                        ],
                      ),
                      // Right side: Time and info button
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            call.time,
                            style: TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                          SizedBox(width: 8),
                          InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => PhoneInfo(call: call),
                                ),
                              );
                            },
                            child: Icon(
                              Icons.info,
                              size: 24,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
