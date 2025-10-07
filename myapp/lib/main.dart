import 'package:flutter/material.dart';
import 'package:myapp/AuthScreenRender.dart';
import 'package:myapp/DataBase/mongo.dart'; // Import your DB file

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); // Required for async in main
  await MongoDatabase.connect();             // Connect to MongoDB
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: HomeScreen(), // Your main screen
    );
  }
}
