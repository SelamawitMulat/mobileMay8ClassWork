import 'dart:math';
import 'package:flutter/material.dart';
import 'package:lab_class/models/photo.dart';
import 'package:lab_class/services/api_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? photoUrl;

  Future<void> getSinglePhoto() async {
    final randomId = Random().nextInt(100) + 1;

    final photo = await ApiService.getPhoto(randomId);

    setState(() {
      photoUrl = photo.url;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Photo API")),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: getSinglePhoto,
                child: const Text("GET SINGLE"),
              ),

              const SizedBox(height: 15),

              const Text(
                "press button to make API request",
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 20),

              if (photoUrl != null)
                Text(photoUrl!, textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }
}
