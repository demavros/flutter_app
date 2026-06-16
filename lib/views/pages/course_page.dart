import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_app/data/classes/activity_class.dart';
import 'package:http/http.dart' as http;


class CoursePage extends StatefulWidget {
  const CoursePage({super.key});

  @override
  State<CoursePage> createState() => _CoursePageState();
}

class _CoursePageState extends State<CoursePage> {
  late Future<Activity> futureActivity;
  bool isFirst = true;
  @override
  void initState() {
    super.initState();
    futureActivity = fetchActivity();
  }

  Future<Activity> fetchActivity() async {
    final response = await http.get(
      Uri.parse('https://bored-api.appbrewery.com/random'),
    );

    if (response.statusCode == 200) {
      return Activity.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load activity');
    }
  }

  Widget buildInfoTile(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$title: ',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
          Expanded(
            child: Text(value),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Random Activity'),
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                isFirst = !isFirst;
              });
            }, 
            icon: Icon(Icons.switch_access_shortcut),
          )
        ],
      ),
      body: FutureBuilder<Activity>(
        future: futureActivity,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            final activity = snapshot.data!;

            return Padding(
              padding: const EdgeInsets.all(16),
              child: AnimatedCrossFade(
                firstChild: Card(
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: ListView(
                    children: [
                      Text(
                        activity.activity,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 20),

                      buildInfoTile('Type', activity.type),
                      buildInfoTile(
                        'Availability',
                        activity.availability.toString(),
                      ),
                      buildInfoTile(
                        'Participants',
                        activity.participants.toString(),
                      ),
                      buildInfoTile(
                        'Price',
                        activity.price.toString(),
                      ),
                      buildInfoTile(
                        'Accessibility',
                        activity.accessibility,
                      ),
                      buildInfoTile(
                        'Duration',
                        activity.duration,
                      ),
                      buildInfoTile(
                        'Kid Friendly',
                        activity.kidFriendly ? 'Yes' : 'No',
                      ),
                      buildInfoTile(
                        'Link',
                        activity.link,
                      ),
                      buildInfoTile(
                        'Key',
                        activity.key,
                      ),
                    ],
                  ),
                ),
              ), 
                secondChild: Center(child: Image.asset('assets/images/bg.jpg'),), 
                crossFadeState: isFirst ? CrossFadeState.showFirst : CrossFadeState.showSecond, 
                duration: Duration(milliseconds: 300),
              )
            );
          } else if (snapshot.hasError) {
            return Center(
              child: Text('${snapshot.error}'),
            );
          }

          return const Center(
            child: CircularProgressIndicator(),
          );
        },
      ),
    );
  }
}