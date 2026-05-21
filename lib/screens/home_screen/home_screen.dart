import 'package:flutter/material.dart';
import 'package:instructions/data/local/stores/disease_store.dart';
import 'package:instructions/screens/widgets/disease_list.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Row(
          spacing: 2,
          mainAxisSize: .min,
          children: [
            Icon(Icons.local_hospital, color: Colors.white),
            Text("Health Care", style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: .w600,
            ),),
            Icon(Icons.local_hospital, color: Colors.white),
          ],
        ),
        backgroundColor: Colors.deepOrangeAccent,
      ),
      body: const DiseaseList(diseases: DiseaseStore.diseases),
    );
  }
}
