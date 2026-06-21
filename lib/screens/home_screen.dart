import 'package:flutter/material.dart';
import '../data/doctor_data.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Find Your Doctor"),
        backgroundColor: Colors.deepPurple,
      ),

      body: ListView.builder(
        itemCount: doctors.length,
        itemBuilder: (context, index) {
          final doctor = doctors[index];

          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              leading: CircleAvatar(
                backgroundImage: NetworkImage(doctor.image),
              ),
              title: Text(doctor.name),
              subtitle: Text(doctor.speciality),
              trailing: Text(doctor.rating.toString()),
            ),
          );
        },
      ),
    );
  }
}
