import 'package:flutter/material.dart';

class Results extends StatelessWidget {
  final String result;

  const Results({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Your Health Insights"),
        backgroundColor: Colors.green,
      ),
      backgroundColor: Colors.grey.shade100,

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: result.isEmpty
            ? const Center(
          child: Text(
            "No data generated",
            style: TextStyle(fontSize: 16),
          ),
        )
            : Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 6,
                offset: Offset(0, 3),
              )
            ],
          ),
          child: SingleChildScrollView(
            child: Text(
              result,
              style: const TextStyle(
                fontSize: 16,
                height: 1.5,
              ),
            ),
          ),
        ),
      ),
    );
  }
}