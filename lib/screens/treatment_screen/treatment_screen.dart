import 'package:flutter/material.dart';
import 'package:instructions/data/local/models/disease.dart';

import '../widgets/build_point.dart';

class TreatmentScreen extends StatelessWidget {
  final Disease disease;

  const TreatmentScreen({super.key, required this.disease});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Colors.white,
            size: 28,
          ),
        ),
        title: Text(disease.name, style: const TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.deepOrangeAccent,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            spacing: 15,
            mainAxisAlignment: .center,
            children: [
              const Text(
                "Treatment",
                style: TextStyle(fontSize: 32, fontWeight: .w800),
              ),
              const Divider(
                radius: BorderRadiusGeometry.all(Radius.circular(16)),
                thickness: 4,
              ),
              ...disease.treatments.map((step) => BuildPoint(point: step)),
              const Divider(
                radius: BorderRadiusGeometry.all(Radius.circular(16)),
                thickness: 4,
              ),
              const Text(
                "Symptoms",
                style: TextStyle(fontSize: 32, fontWeight: .w800),
              ),
              const Divider(
                radius: BorderRadiusGeometry.all(Radius.circular(16)),
                thickness: 4,
              ),
              ...disease.symptoms.map((step) => BuildPoint(point: step)),
            ],
          ),
        ),
      ),
    );
  }
}
