import 'package:flutter/material.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Attendance History")),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 10,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              leading: const Icon(Icons.calendar_today),
              title: Text("Date: 2026-02-${index + 1}"),
              subtitle: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Check In: 09:00 AM"),
                  Text("Check Out: 06:00 PM"),
                ],
              ),
              trailing: const Text("9h"),
            ),
          );
        },
      ),
    );
  }
}